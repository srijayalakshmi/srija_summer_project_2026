clear all
set more off
macro drop _all

// Ensure required community-contributed packages (require, ftools, reghdfe, estout) are installed
foreach pkg in require ftools reghdfe estout {
    capture which `pkg'
    if _rc != 0 {
        ssc install `pkg', replace
    }
}
capture ftools, compile
capture reghdfe, compile

global PANEL   "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Panels"
global SIP     "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Output"
global TEX_OUT "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Output/Tables_TEX"
global RTF_OUT "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Output/Tables_RTF"

cap mkdir "$SIP"
cap mkdir "$TEX_OUT"
cap mkdir "$RTF_OUT"

**# PART 1: LOAD MERGED PANEL & CONSTRUCT PREDETERMINED CONTROLS
use "$PANEL/SIP_analysis.dta", clear

// Declare strict consecutive-wave panel structure (Waves 25-37)
xtset PANEL_ID WAVE_NO, delta(1)
sort PANEL_ID WAVE_NO

// Quick diagnostics requested in review: Age, WORK_CATEGORY, and WPI_INPUT scale by wave
summarize AGE_YRS, detail
tab WAVE_NO WORK_CATEGORY, missing
bysort WAVE_NO: summarize WPI_INPUT INF_CPI

// Restrict analysis sample to working-age adults (Age 15+)
drop if AGE_YRS < 15 | missing(AGE_YRS)
xtset PANEL_ID WAVE_NO, delta(1)

// Effective weight fallback so Waves 29-37 are never dropped if GE15_MEM_WGT_FOR_COUNTRY_W is missing
cap drop wgt_eff wmean wgt_norm
gen double wgt_eff = GE15_MEM_WGT_FOR_COUNTRY_W if !missing(GE15_MEM_WGT_FOR_COUNTRY_W) & GE15_MEM_WGT_FOR_COUNTRY_W > 0
replace wgt_eff = 1.0 if missing(wgt_eff)
label var wgt_eff "Effective survey weight (GE15_MEM_WGT_FOR_COUNTRY_W, fallback=1 if missing)"

// Normalise within wave so every wave has mean weight = 1 (prevents fallback=1 waves from having near-zero influence)
bysort WAVE_NO: egen double wmean = mean(wgt_eff)
gen double wgt_norm = wgt_eff / wmean if wmean > 0
replace wgt_norm = 1.0 if missing(wgt_norm)
label var wgt_norm "Within-wave normalised survey weight (mean=1 per wave)"
drop wmean

// Quick diagnostic: verify wave coverage of original weight vs effective/normalised weight
bysort WAVE_NO: count if !missing(GE15_MEM_WGT_FOR_COUNTRY_W)
bysort WAVE_NO: summarize wgt_norm

// 1A. Demographic & Geographic Controls (safely decodes value-labelled numeric CPHS variables)
cap drop AGE2 EDU_NUM MARRIED URBAN FEMALE MIGRANT SEASON_FE N_WAVES

gen double AGE2 = AGE_YRS * AGE_YRS
label var AGE2 "Age squared"

// Parse numeric years of schooling from EDU
capture confirm string variable EDU
if _rc == 0 {
    gen _edu_str = strtrim(EDU)
}
else {
    decode EDU, gen(_edu_str)
    replace _edu_str = strtrim(_edu_str)
}
gen byte EDU_NUM = .
replace EDU_NUM = 0  if inlist(_edu_str, "No Education", "Illiterate", "Not Applicable", "Pre School")
replace EDU_NUM = 2  if regexm(_edu_str, "^1st|^2nd|^3rd|^4th|Below Primary|Literate without")
replace EDU_NUM = 5  if regexm(_edu_str, "^5th|Primary")
replace EDU_NUM = 8  if regexm(_edu_str, "^6th|^7th|^8th|Middle|Upper Primary")
replace EDU_NUM = 10 if regexm(_edu_str, "^9th|^10th|Matric|Secondary") & !regexm(_edu_str, "Higher|Senior")
replace EDU_NUM = 12 if regexm(_edu_str, "^11th|^12th|Higher Secondary|Senior Secondary|Intermediate|Diploma")
replace EDU_NUM = 15 if regexm(_edu_str, "Graduate|Bachelor|B\.A|B\.Sc|B\.Com|B\.Tech|B\.E") & !regexm(_edu_str, "Post")
replace EDU_NUM = 17 if regexm(_edu_str, "Post Graduate|Master|M\.A|M\.Sc|M\.Com|M\.Tech|MBA|Ph\.D|Doctorate|Professional")
destring _edu_str, gen(_edu_raw) force
replace EDU_NUM = _edu_raw if missing(EDU_NUM) & inrange(_edu_raw, 0, 22)
drop _edu_str _edu_raw
label var EDU_NUM "Years of schooling (numeric proxy)"

// Marital status
capture confirm string variable MARITAL_STATUS
if _rc == 0 {
    gen _mar_str = strtrim(MARITAL_STATUS)
}
else {
    decode MARITAL_STATUS, gen(_mar_str)
    replace _mar_str = strtrim(_mar_str)
}
gen byte MARRIED = (_mar_str == "Married") if !missing(_mar_str) & _mar_str != ""
drop _mar_str
label var MARRIED "=1 if currently married"

// Urban indicator (REGION_TYPE: 1=Rural, 2=Urban in value-labelled CPHS data)
capture confirm string variable REGION_TYPE
if _rc == 0 {
    gen _reg_str = upper(strtrim(REGION_TYPE))
}
else {
    decode REGION_TYPE, gen(_reg_str)
    replace _reg_str = upper(strtrim(_reg_str))
}
gen byte URBAN = (_reg_str == "URBAN") if !missing(_reg_str) & _reg_str != ""
drop _reg_str
label var URBAN "=1 if urban household"

// Gender indicator (GENDER: 1=Female, 2=Male in value-labelled CPHS data)
capture confirm string variable GENDER
if _rc == 0 {
    gen _gen_str = strtrim(GENDER)
}
else {
    decode GENDER, gen(_gen_str)
    replace _gen_str = strtrim(_gen_str)
}
gen byte FEMALE = (_gen_str == "Female") if !missing(_gen_str) & _gen_str != ""
drop _gen_str
label var FEMALE "=1 if female"

// State-of-origin migrant indicator (time-invariant)
capture confirm string variable STATE_OF_ORIGIN
if _rc == 0 {
    capture confirm string variable STATE
    if _rc == 0 {
        gen byte MIGRANT = (strtrim(STATE_OF_ORIGIN) != strtrim(STATE)) if !missing(STATE_OF_ORIGIN, STATE) & strtrim(STATE_OF_ORIGIN) != ""
    }
}
else {
    decode STATE_OF_ORIGIN, gen(_orig_str)
    decode STATE, gen(_st_str)
    gen byte MIGRANT = (strtrim(_orig_str) != strtrim(_st_str)) if !missing(_orig_str, _st_str) & strtrim(_orig_str) != ""
    drop _orig_str _st_str
}
label var MIGRANT "=1 if state of origin differs from current state"

// Wave-of-year seasonal fixed effect (1, 2, 3 across 4-month CPHS waves)
gen byte SEASON_FE = mod(WAVE_NO - 1, 3) + 1
label var SEASON_FE "CPHS wave-of-year seasonal fixed effect (1=Jan-Apr, 2=May-Aug, 3=Sep-Dec)"

// Panel retention count per individual
bysort PANEL_ID: gen int N_WAVES = _N
label var N_WAVES "Total waves observed for individual PANEL_ID"

// 1B. Wave-Level Cumulative CPI Deflator & Real Predetermined (t-1) Income Buffers
preserve
    keep WAVE_NO INF_CPI
    collapse (mean) INF_CPI, by(WAVE_NO)
    sort WAVE_NO
    gen double CPI_INDEX = 100
    replace CPI_INDEX = CPI_INDEX[_n-1] * (1 + (INF_CPI / 100) * (4 / 12)) if _n > 1 & !missing(INF_CPI)
    replace CPI_INDEX = CPI_INDEX[_n-1] if _n > 1 & missing(INF_CPI)
    keep WAVE_NO CPI_INDEX
    tempfile cpi_def
    save `cpi_def', replace
restore

cap drop CPI_INDEX
merge m:1 WAVE_NO using `cpi_def', keep(master match) nogen
xtset PANEL_ID WAVE_NO, delta(1)

cap drop REAL_INC_OWN REAL_INC_HH_OTHER INC_NONLABOR_SH ///
         LN_INC_OWN LN_INC_HH_OTHER ///
         L_LN_INC_OWN L_LN_INC_HH_OTHER L_INC_NONLABOR_SH

// Deflate individual total income and other household members' income using cumulative CPI index
gen double REAL_INC_OWN      = (INC_FRM_ALL_SRCS / (CPI_INDEX / 100)) if !missing(INC_FRM_ALL_SRCS, CPI_INDEX)
gen double _hh_other_nom     = max(0, TOT_INC - INC_FRM_ALL_SRCS) if !missing(TOT_INC, INC_FRM_ALL_SRCS)
gen double REAL_INC_HH_OTHER = (_hh_other_nom / (CPI_INDEX / 100)) if !missing(_hh_other_nom, CPI_INDEX)

// Build non-labour & transfer income safely using verified CPHS household and all-member pension variables
local nonlab_candidates INC_OF_HH_FRM_GOVT_TRF INC_OF_HH_FRM_PVT_TRF ///
                        INC_OF_HH_FRM_IN_KIND_GOVT_TRF INC_OF_HH_FRM_NGO_TRF ///
                        INC_OF_HH_FRM_RENT INC_OF_ALL_MEMS_FRM_PENSION

local valid_nonlab ""
foreach v of local nonlab_candidates {
    capture confirm variable `v'
    if _rc == 0 {
        local valid_nonlab "`valid_nonlab' `v'"
    }
}

egen double _hh_nonlab = rowtotal(`valid_nonlab'), missing
gen double INC_NONLABOR_SH = (_hh_nonlab / TOT_INC) if TOT_INC > 0 & !missing(TOT_INC, _hh_nonlab)
replace INC_NONLABOR_SH = 0 if TOT_INC == 0 & !missing(TOT_INC)
replace INC_NONLABOR_SH = min(max(INC_NONLABOR_SH, 0), 1) if !missing(INC_NONLABOR_SH)
drop _hh_other_nom _hh_nonlab

// Inverse hyperbolic sine (asinh) preserves valid zero incomes without dropping observations
gen double LN_INC_OWN      = asinh(REAL_INC_OWN)
gen double LN_INC_HH_OTHER = asinh(REAL_INC_HH_OTHER)

// Lag income controls to t-1 so they are strictly predetermined prior to wave-t mobility
gen double L_LN_INC_OWN      = L.LN_INC_OWN
gen double L_LN_INC_HH_OTHER = L.LN_INC_HH_OTHER
gen double L_INC_NONLABOR_SH = L.INC_NONLABOR_SH

label var REAL_INC_OWN      "Real individual total income (constant prices)"
label var REAL_INC_HH_OTHER "Real other household members' income (constant prices)"
label var INC_NONLABOR_SH   "Household non-labour & transfer income share"
label var L_LN_INC_OWN      "L1. Real individual total income (asinh)"
label var L_LN_INC_HH_OTHER "L1. Real other household members' income (asinh)"
label var L_INC_NONLABOR_SH "L1. Household non-labour & transfer income share"

// 1C. Predetermined (t-1) Financial Inclusion & Benefit Access Controls (Tier 2 Sensitivity)
foreach raw_v in HAS_BANK_AC HAS_PF_AC HAS_HEALTH_INS HAS_MOBILE HAS_CREDITCARD HAS_KISAN_CREDITCARD {
    local short_v = subinstr("`raw_v'", "HAS_", "", .)
    cap drop `short_v'
    capture confirm string variable `raw_v'
    if _rc == 0 {
        gen byte `short_v' = inlist(strtrim(`raw_v'), "Y", "Yes") if !missing(`raw_v') & strtrim(`raw_v') != ""
    }
    else {
        local _lbl : value label `raw_v'
        if "`_lbl'" != "" {
            decode `raw_v', gen(_tmp_fin)
            gen byte `short_v' = inlist(strtrim(_tmp_fin), "Y", "Yes") if !missing(_tmp_fin) & strtrim(_tmp_fin) != ""
            drop _tmp_fin
        }
        else {
            gen byte `short_v' = (`raw_v' == 1) if inlist(`raw_v', 0, 1)
        }
    }
}

cap drop CREDIT_ACC L_BANK_ACC L_PF_COV L_HEALTH_INS L_MOBILE_ACC L_CREDIT_ACC
gen byte CREDIT_ACC = (CREDITCARD == 1 | KISAN_CREDITCARD == 1) if !missing(CREDITCARD) | !missing(KISAN_CREDITCARD)

gen byte L_BANK_ACC   = L.BANK_AC
gen byte L_PF_COV     = L.PF_AC
gen byte L_HEALTH_INS = L.HEALTH_INS
gen byte L_MOBILE_ACC = L.MOBILE
gen byte L_CREDIT_ACC = L.CREDIT_ACC

label var L_BANK_ACC   "L1. Holds bank account"
label var L_PF_COV     "L1. Holds Provident Fund (PF) account"
label var L_HEALTH_INS "L1. Holds health insurance"
label var L_MOBILE_ACC "L1. Owns mobile phone"
label var L_CREDIT_ACC "L1. Holds credit / Kisan credit card"

// 1D. Predetermined (t-1) Industry & Manufacturing Exposure Variables + Lead Placebo
cap drop L_NIC_2D_NUM L_NIC_SALIENCE L_IS_MANUF F1_q4_wtd_mean

gen int  L_NIC_2D_NUM   = L.NIC_2D_NUM
gen byte L_NIC_SALIENCE = L.NIC_SALIENCE
label values L_NIC_SALIENCE nic_sal_lbl
gen byte L_IS_MANUF     = inrange(L_NIC_2D_NUM, 10, 33) if !missing(L_NIC_2D_NUM)

// 1-wave lead of IIMA BIES forward cost expectation (used in Part 6 placebo falsification test)
gen double F1_q4_wtd_mean = F.q4_wtd_mean

label var L_NIC_2D_NUM   "L1. 2-digit NIC industry code"
label var L_NIC_SALIENCE "L1. 2-digit NIC market orientation"
label var L_IS_MANUF     "L1. Employed in Manufacturing (NIC 10-33)"
label var F1_q4_wtd_mean "F1. Lead IIMA BIES forward cost expectation (%) --- placebo"

// Clean presentation labels for macro and IIMA BIES regressors
label var L_IIP_INDUSTRY     "L1. Industry IIP Growth (YoY %)"
label var L2_IIP_INDUSTRY    "L2. Industry IIP Growth (YoY %)"
label var L_CREDIT_INDUSTRY  "L1. Industry Bank Credit Growth (YoY %)"
label var L2_CREDIT_INDUSTRY "L2. Industry Bank Credit Growth (YoY %)"
label var L_WPI_INPUT        "L1. Industry WPI Input Inflation (YoY %)"
label var L2_WPI_INPUT       "L2. Industry WPI Input Inflation (YoY %)"
label var L_INF_CPI          "L1. Consumer Price Inflation (CPI YoY %)"
label var L2_INF_CPI         "L2. Consumer Price Inflation (CPI YoY %)"

label var L1_q4_wtd_mean     "L1. IIMA BIES Forward Cost Expectation (%)"
label var L2_q4_wtd_mean     "L2. IIMA BIES Forward Cost Expectation (%)"
label var L1_q4_sd           "L1. IIMA BIES Cost Expectation Dispersion (SD)"
label var L1_q5_wtd_mean     "L1. IIMA BIES Firm CPI Inflation Expectation (%)"
label var L1_q3_wtd_mean     "L1. IIMA BIES Backward Cost Perception (%)"
label var L1_q1_net_balance  "L1. IIMA BIES Profit Margin Net Balance"
label var L1_q2_net_balance  "L1. IIMA BIES Sales Level Net Balance"

// Define Control & Regressor Global Macros (parsimonious to prevent wave-level collinearity)
global CONTROLS_BASE AGE_YRS AGE2 EDU_NUM MARRIED URBAN L_LN_INC_OWN L_LN_INC_HH_OTHER L_INC_NONLABOR_SH
global CONTROLS_FULL $CONTROLS_BASE L_BANK_ACC L_MOBILE_ACC L_HEALTH_INS L_CREDIT_ACC L_PF_COV

global MACRO_IND_LAGS L_IIP_INDUSTRY L2_IIP_INDUSTRY L_CREDIT_INDUSTRY L2_CREDIT_INDUSTRY L_WPI_INPUT L2_WPI_INPUT L_INF_CPI L2_INF_CPI
global BIES_MAIN_LAGS L1_q4_wtd_mean L1_q4_sd
global BIES_MANUF_CTRL L_INF_CPI

**# PART 2: BINARY VARIABLES AUDIT & DESCRIPTIVE STATISTICS (.TEX & .RTF)

// 2A. Binary Variables & Unique Observed Entries Audit Table (written directly to .tex and .rtf)
local bin_vars MARRIED URBAN FEMALE MIGRANT ///
               BANK_AC PF_AC HEALTH_INS MOBILE CREDITCARD KISAN_CREDITCARD CREDIT_ACC ///
               L_BANK_ACC L_PF_COV L_HEALTH_INS L_MOBILE_ACC L_CREDIT_ACC L_IS_MANUF ///
               WORK_UPWARD_MOB WORK_DOWNWARD_MOB WORK_SWITCH ///
               FORMAL_TO_INFORMAL INFORMAL_TO_FORMAL ///
               FORMAL_TO_SELFEMP SELFEMP_TO_FORMAL INFORMAL_TO_SELFEMP SELFEMP_TO_INFORMAL ///
               NONEMP_TO_FORMAL NONEMP_TO_SELFEMP NONEMP_TO_INFORMAL ///
               FORMAL_TO_NONEMP SELFEMP_TO_NONEMP INFORMAL_TO_NONEMP ///
               JOB_ENTRY JOB_LOSS ///
               OCC_UPWARD_MOB OCC_DOWNWARD_MOB NCO_DIV_SWITCH ///
               NIC_UPWARD_MOB NIC_DOWNWARD_MOB NIC_2D_SWITCH SALIENCE_SWITCH ///
               JOINT_UPWARD_MOB WORK_ONLY_UP_MOB OCC_ONLY_UP_MOB ///
               JOINT_DOWNWARD_MOB WORK_ONLY_DOWN_MOB OCC_ONLY_DOWN_MOB

preserve
    clear
    set obs 0
    gen str40 Variable = ""
    gen str120 Unique_Entries = ""
    tempfile bin_audit
    save `bin_audit', replace
restore

foreach v of local bin_vars {
    capture confirm variable `v'
    if _rc == 0 {
        quietly levelsof `v', local(uvals)
        local vlbl : value label `v'
        local entry_str ""
        foreach val of local uvals {
            if "`vlbl'" != "" {
                local lbl_txt : label `vlbl' `val'
                local item "`val' (`lbl_txt')"
            }
            else {
                local item "`val'"
            }
            if "`entry_str'" == "" local entry_str "`item'"
            else local entry_str "`entry_str', `item'"
        }
        if "`entry_str'" == "" local entry_str "All missing"

        preserve
            clear
            set obs 1
            gen str40 Variable = "`v'"
            gen str120 Unique_Entries = "`entry_str'"
            append using `bin_audit'
            save `bin_audit', replace
        restore
    }
}

preserve
    use `bin_audit', clear
    gen int _ord = _N - _n + 1
    sort _ord
    drop _ord

    gen str60 Variable_tex = subinstr(Variable, "_", "\_", .)
    gen str140 Unique_tex  = subinstr(Unique_Entries, "_", "\_", .)
    replace Unique_tex     = subinstr(Unique_tex, "%", "\%", .)

    // Export LaTeX table directly via file write ([H], single \_, clean \label, scaled to \textwidth)
    cap file close texf
    file open texf using "$TEX_OUT/Table_Binary_Unique_Entries.tex", write replace
    file write texf "\begin{table}[H]\centering" _n
    file write texf "\caption{Coded Binary Variables and Unique Observed Entries\label{tab:bin_unique}}" _n
    file write texf "\resizebox{\textwidth}{!}{%" _n
    file write texf "\begin{tabular}{ll}" _n
    file write texf "\toprule" _n
    file write texf "Variable & Unique Entries \\" _n
    file write texf "\midrule" _n
    local N_rows = _N
    forvalues i = 1/`N_rows' {
        local v_t = Variable_tex[`i']
        local u_t = Unique_tex[`i']
        file write texf "`v_t' & `u_t' \\" _n
    }
    file write texf "\bottomrule" _n
    file write texf "\end{tabular}%" _n
    file write texf "}" _n
    file write texf "\end{table}" _n
    file close texf

    // Export RTF table directly via file write
    cap file close rtff
    file open rtff using "$RTF_OUT/Table_Binary_Unique_Entries.rtf", write replace
    file write rtff "{\rtf1\ansi\deff0 {\fonttbl{\f0 Times New Roman;}}\fs22" _n
    file write rtff "{\b Coded Binary Variables and Unique Observed Entries}\par\par" _n
    file write rtff "\trowd\trgaph108\cellx4200\cellx9600\intbl {\b Variable}\cell {\b Unique Entries}\cell\row" _n
    forvalues i = 1/`N_rows' {
        local v_r = Variable[`i']
        local u_r = Unique_Entries[`i']
        file write rtff "\trowd\trgaph108\cellx4200\cellx9600\intbl `v_r'\cell `u_r'\cell\row" _n
    }
    file write rtff "}" _n
    file close rtff
restore

// 2B. Summary Statistics — Full Consecutive-Wave Sample (Table 1A)
global DESC_MAIN AGE_YRS FEMALE EDU_NUM MARRIED URBAN MIGRANT ///
                 REAL_INC_OWN REAL_INC_HH_OTHER INC_NONLABOR_SH ///
                 WORK_UPWARD_MOB WORK_DOWNWARD_MOB OCC_UPWARD_MOB OCC_DOWNWARD_MOB ///
                 NIC_2D_SWITCH JOB_LOSS JOINT_UPWARD_MOB WORK_ONLY_UP_MOB OCC_ONLY_UP_MOB ///
                 JOINT_DOWNWARD_MOB WORK_ONLY_DOWN_MOB OCC_ONLY_DOWN_MOB ///
                 IIP_INDUSTRY CREDIT_INDUSTRY WPI_INPUT INF_CPI

estpost summarize $DESC_MAIN [aw = wgt_norm] if !missing(L_WORK_CATEGORY)

esttab . using "$TEX_OUT/Table1A_Descriptive_Stats_Full.tex", replace booktabs label ///
    cells("mean(fmt(3)) sd(fmt(3)) min(fmt(2)) max(fmt(2)) count(fmt(0))") ///
    title("Summary Statistics: Full Consecutive-Wave Panel Sample\label{tab:desc_full}") ///
    noobs nogaps compress ///
    note("Weighted using within-wave normalised survey weights (wgt_norm, mean=1 per wave). Restricted to age 15+ consecutive person-wave observations (t-1, t).")

esttab . using "$RTF_OUT/Table1A_Descriptive_Stats_Full.rtf", replace label ///
    cells("mean(fmt(3)) sd(fmt(3)) min(fmt(2)) max(fmt(2)) count(fmt(0))") ///
    title("Summary Statistics: Full Consecutive-Wave Panel Sample") ///
    noobs nogaps compress ///
    note("Weighted using within-wave normalised survey weights (wgt_norm, mean=1 per wave). Restricted to age 15+ consecutive person-wave observations (t-1, t).")

// 2C. Summary Statistics — Manufacturing Sub-Sample with IIMA BIES Coverage (Table 1B)
global DESC_BIES q4_wtd_mean q4_sd q5_wtd_mean q3_wtd_mean q1_net_balance q2_net_balance ///
                 WORK_UPWARD_MOB WORK_DOWNWARD_MOB OCC_UPWARD_MOB OCC_DOWNWARD_MOB ///
                 WORK_ONLY_DOWN_MOB OCC_ONLY_DOWN_MOB JOB_LOSS

tab WAVE_NO if L_IS_MANUF == 1 & !missing(L1_q4_wtd_mean)
estpost summarize $DESC_BIES [aw = wgt_norm] if L_IS_MANUF == 1 & !missing(L1_q4_wtd_mean)

esttab . using "$TEX_OUT/Table1B_Descriptive_Stats_BIES_Manuf.tex", replace booktabs label ///
    cells("mean(fmt(3)) sd(fmt(3)) min(fmt(2)) max(fmt(2)) count(fmt(0))") ///
    title("Summary Statistics: Manufacturing Workers in IIMA BIES-Covered Waves\label{tab:desc_bies}") ///
    noobs nogaps compress ///
    note("Sample restricted to workers aged 15+ employed in manufacturing (NIC 10--33) at t-1 in waves with non-missing lagged IIMA Misra Centre BIES data. Weighted using wgt_norm.")

esttab . using "$RTF_OUT/Table1B_Descriptive_Stats_BIES_Manuf.rtf", replace label ///
    cells("mean(fmt(3)) sd(fmt(3)) min(fmt(2)) max(fmt(2)) count(fmt(0))") ///
    title("Summary Statistics: Manufacturing Workers in IIMA BIES-Covered Waves") ///
    noobs nogaps compress ///
    note("Sample restricted to workers aged 15+ employed in manufacturing (NIC 10-33) at t-1 in waves with non-missing lagged IIMA Misra Centre BIES data. Weighted using wgt_norm.")

// Weighted Wave-to-Wave Transition Matrix across WORK_CATEGORY (t-1 vs t)
tab L_WORK_CATEGORY WORK_CATEGORY [aw = wgt_norm], row nofreq

**# PART 3: DESIGN A — ECONOMY-WIDE INDUSTRY-MATCHED MACRO DISTRIBUTED LAG TWFE
eststo clear

eststo m_work_up: reghdfe WORK_UPWARD_MOB   $MACRO_IND_LAGS $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)
lincom L_IIP_INDUSTRY + L2_IIP_INDUSTRY
lincom L_CREDIT_INDUSTRY + L2_CREDIT_INDUSTRY
lincom L_INF_CPI + L2_INF_CPI

eststo m_work_dn: reghdfe WORK_DOWNWARD_MOB $MACRO_IND_LAGS $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)
lincom L_IIP_INDUSTRY + L2_IIP_INDUSTRY
lincom L_CREDIT_INDUSTRY + L2_CREDIT_INDUSTRY
lincom L_INF_CPI + L2_INF_CPI

eststo m_occ_up:  reghdfe OCC_UPWARD_MOB    $MACRO_IND_LAGS $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo m_occ_dn:  reghdfe OCC_DOWNWARD_MOB  $MACRO_IND_LAGS $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo m_nic_sw:  reghdfe NIC_2D_SWITCH     $MACRO_IND_LAGS $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo m_jloss:   reghdfe JOB_LOSS          $MACRO_IND_LAGS $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)
lincom L_IIP_INDUSTRY + L2_IIP_INDUSTRY
lincom L_CREDIT_INDUSTRY + L2_CREDIT_INDUSTRY
lincom L_INF_CPI + L2_INF_CPI

esttab m_work_up m_work_dn m_occ_up m_occ_dn m_nic_sw m_jloss using "$TEX_OUT/Table2_Main_Industry_Macro_TWFE.tex", ///
    replace booktabs label ///
    title("Industry-Matched Macroeconomic Shocks and Worker Mobility (All Sectors)\label{tab:main_macro}") ///
    mtitles("Contract Up" "Contract Down" "Skill Up" "Skill Down" "NIC Switch" "Job Loss") ///
    star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
    keep($MACRO_IND_LAGS) nocons ///
    stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
    addnotes("All models include Individual FE, State FE, Wave-of-Year Seasonal FE, and 2-digit NIC linear trends." ///
             "Note: Contract Down includes exits to unemployment and OOWF, so it overlaps with Job Loss." ///
             "Weighted by within-wave normalised weights (wgt_norm); SEs two-way clustered by Individual and L1 2-digit NIC.")

esttab m_work_up m_work_dn m_occ_up m_occ_dn m_nic_sw m_jloss using "$RTF_OUT/Table2_Main_Industry_Macro_TWFE.rtf", ///
    replace label ///
    title("Industry-Matched Macroeconomic Shocks and Worker Mobility (All Sectors)") ///
    mtitles("Contract Up" "Contract Down" "Skill Up" "Skill Down" "NIC Switch" "Job Loss") ///
    star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
    keep($MACRO_IND_LAGS) nocons ///
    stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
    addnotes("All models include Individual FE, State FE, Wave-of-Year Seasonal FE, and 2-digit NIC linear trends." ///
             "Note: Contract Down includes exits to unemployment and OOWF, so it overlaps with Job Loss." ///
             "Weighted by within-wave normalised weights (wgt_norm); SEs two-way clustered by Individual and L1 2-digit NIC.")

**# PART 4: DESIGN B — MANUFACTURING IIMA BIES EXPECTATIONS & UNCERTAINTY MODEL
eststo clear

eststo b_work_up: reghdfe WORK_UPWARD_MOB   $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

tab WAVE_NO if e(sample)

eststo b_work_dn: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo b_occ_up:  reghdfe OCC_UPWARD_MOB    $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo b_occ_dn:  reghdfe OCC_DOWNWARD_MOB  $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo b_nic_sw:  reghdfe NIC_2D_SWITCH     $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

eststo b_jloss:   reghdfe JOB_LOSS          $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

esttab b_work_up b_work_dn b_occ_up b_occ_dn b_nic_sw b_jloss using "$TEX_OUT/Table3_Manufacturing_BIES_Expectations.tex", ///
    replace booktabs label ///
    title("IIMA Misra Centre BIES Cost Expectations, Dispersion, and Manufacturing Worker Mobility\label{tab:bies_manuf}") ///
    mtitles("Contract Up" "Contract Down" "Skill Up" "Skill Down" "NIC Switch" "Job Loss") ///
    star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
    keep($BIES_MAIN_LAGS $BIES_MANUF_CTRL) nocons ///
    stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
    addnotes("Sample restricted to workers employed in Manufacturing (NIC 10--33) at t-1 in IIMA Misra Centre BIES-covered waves." ///
             "Controls for realised CPI Inflation and predetermined worker covariates. Weighted using wgt_norm." ///
             "Absorbs Individual FE, State FE, Wave-of-Year Seasonal FE, and 2-digit Manufacturing NIC trends. Two-way clustered SEs.")

esttab b_work_up b_work_dn b_occ_up b_occ_dn b_nic_sw b_jloss using "$RTF_OUT/Table3_Manufacturing_BIES_Expectations.rtf", ///
    replace label ///
    title("IIMA Misra Centre BIES Cost Expectations, Dispersion, and Manufacturing Worker Mobility") ///
    mtitles("Contract Up" "Contract Down" "Skill Up" "Skill Down" "NIC Switch" "Job Loss") ///
    star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
    keep($BIES_MAIN_LAGS $BIES_MANUF_CTRL) nocons ///
    stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
    addnotes("Sample restricted to workers employed in Manufacturing (NIC 10-33) at t-1 in IIMA Misra Centre BIES-covered waves." ///
             "Controls for realised CPI Inflation and predetermined worker covariates. Weighted using wgt_norm." ///
             "Absorbs Individual FE, State FE, Wave-of-Year Seasonal FE, and 2-digit Manufacturing NIC trends. Two-way clustered SEs.")

// 4B. Sensitivity Check: Design B WITHOUT 2-digit NIC linear trends
eststo clear
eststo bt_work_dn: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE) vce(cluster PANEL_ID L_NIC_2D_NUM)
eststo bt_occ_dn:  reghdfe OCC_DOWNWARD_MOB  $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE) vce(cluster PANEL_ID L_NIC_2D_NUM)
eststo bt_nic_sw:  reghdfe NIC_2D_SWITCH     $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE) vce(cluster PANEL_ID L_NIC_2D_NUM)
eststo bt_jloss:   reghdfe JOB_LOSS          $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE) vce(cluster PANEL_ID L_NIC_2D_NUM)

esttab bt_work_dn bt_occ_dn bt_nic_sw bt_jloss using "$TEX_OUT/Table3B_Manufacturing_BIES_NoTrends.tex", ///
    replace booktabs label ///
    title("Sensitivity: Manufacturing BIES Expectations Without Industry Linear Trends\label{tab:bies_notrends}") ///
    mtitles("Contract Down" "Skill Down" "NIC Switch" "Job Loss") ///
    star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
    keep($BIES_MAIN_LAGS $BIES_MANUF_CTRL) nocons ///
    stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
    addnotes("Same specification as Table 3 except 2-digit NIC linear trends are omitted. Weighted using wgt_norm.")

**# PART 5: DESIGN C — CONTINUOUS-TREATMENT DiD (WITH STATE x WAVE FIXED EFFECTS)
eststo clear

foreach y in JOB_LOSS OCC_ONLY_DOWN_MOB JOINT_DOWNWARD_MOB WORK_ONLY_DOWN_MOB WORK_ONLY_UP_MOB OCC_ONLY_UP_MOB {
    eststo did_`y': reghdfe `y' ib1.L_WORK_CATEGORY##c.L1_q4_wtd_mean ///
                                ib1.L_WORK_CATEGORY##c.L1_q4_sd ///
                                $CONTROLS_BASE [pw = wgt_norm] ///
                                if L_IS_MANUF == 1, ///
                                absorb(PANEL_ID STATE#WAVE_NO L_NIC_2D_NUM#c.WAVE_NO) ///
                                vce(cluster PANEL_ID L_NIC_2D_NUM)
}

esttab did_JOB_LOSS did_OCC_ONLY_DOWN_MOB did_JOINT_DOWNWARD_MOB ///
       did_WORK_ONLY_DOWN_MOB did_WORK_ONLY_UP_MOB did_OCC_ONLY_UP_MOB ///
       using "$TEX_OUT/Table4_Continuous_DiD_Vulnerability.tex", ///
       replace booktabs label ///
       title("Continuous-Treatment DiD: Manufacturing Contract Vulnerability and IIMA BIES Expectations\label{tab:did_vuln}") ///
       mtitles("Job Loss" "Task Down" "Joint Down" "Casualisation" "Formalisation" "Skill Up") ///
       star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
       keep(2.L_WORK_CATEGORY#c.L1_q4_wtd_mean 3.L_WORK_CATEGORY#c.L1_q4_wtd_mean ///
            2.L_WORK_CATEGORY#c.L1_q4_sd 3.L_WORK_CATEGORY#c.L1_q4_sd) nocons ///
       stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
       addnotes("Coefficients are relative to Formal salaried workers (L_WORK_CATEGORY = 1) in Manufacturing (NIC 10--33)." ///
                "Job Loss and Task Down are feasible for all groups. Casualisation is structurally zero for Informal (cat 3), and Formalisation for Formal (cat 1)." ///
                "Absorbs Individual FE, State x Wave FE, and 2-digit NIC trends. Weighted using wgt_norm. Two-way clustered SEs.")

esttab did_JOB_LOSS did_OCC_ONLY_DOWN_MOB did_JOINT_DOWNWARD_MOB ///
       did_WORK_ONLY_DOWN_MOB did_WORK_ONLY_UP_MOB did_OCC_ONLY_UP_MOB ///
       using "$RTF_OUT/Table4_Continuous_DiD_Vulnerability.rtf", ///
       replace label ///
       title("Continuous-Treatment DiD: Manufacturing Contract Vulnerability and IIMA BIES Expectations") ///
       mtitles("Job Loss" "Task Down" "Joint Down" "Casualisation" "Formalisation" "Skill Up") ///
       star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
       keep(2.L_WORK_CATEGORY#c.L1_q4_wtd_mean 3.L_WORK_CATEGORY#c.L1_q4_wtd_mean ///
            2.L_WORK_CATEGORY#c.L1_q4_sd 3.L_WORK_CATEGORY#c.L1_q4_sd) nocons ///
       stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
       addnotes("Coefficients are relative to Formal salaried workers (L_WORK_CATEGORY = 1) in Manufacturing (NIC 10-33)." ///
                "Job Loss and Task Down are feasible for all groups. Casualisation is structurally zero for Informal (cat 3), and Formalisation for Formal (cat 1)." ///
                "Absorbs Individual FE, State x Wave FE, and 2-digit NIC trends. Weighted using wgt_norm. Two-way clustered SEs.")

**# PART 6: ROBUSTNESS CHECKS & NEXT-WAVE ATTRITION TEST
eststo clear

// R0: Weighted Baseline (same as Table 3 Col 2)
eststo rob_base: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

// R1: Unweighted Estimation
eststo rob_unwtd: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

// R2: Expanded Financial Inclusion & PF Controls ($CONTROLS_FULL)
eststo rob_fullctrl: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_FULL [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

// R3: Forward-Looking vs. Backward-Looking BIES Horse-Race
eststo rob_horserace: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS L1_q3_wtd_mean $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

// R4: Future Lead Placebo Falsification (F1_q4_wtd_mean)
eststo rob_placebo: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS F1_q4_wtd_mean $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

// R5: High-Retention Long-Tenure Sub-Sample (N_WAVES >= 6)
eststo rob_tenure: reghdfe WORK_DOWNWARD_MOB $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1 & N_WAVES >= 6, absorb(PANEL_ID STATE SEASON_FE L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

// R6: Cross-Sector Placebo DiD (Manufacturing NIC 10-33 vs Non-Manufacturing under STATE#WAVE_NO FE)
eststo rob_cross_sec: reghdfe WORK_DOWNWARD_MOB c.L_IS_MANUF#c.L1_q4_wtd_mean c.L_IS_MANUF#c.L1_q4_sd ///
    $CONTROLS_BASE [pw = wgt_norm], ///
    absorb(PANEL_ID STATE#WAVE_NO L_NIC_2D_NUM#c.WAVE_NO) vce(cluster PANEL_ID L_NIC_2D_NUM)

esttab rob_base rob_unwtd rob_fullctrl rob_horserace rob_placebo rob_tenure rob_cross_sec ///
       using "$TEX_OUT/Table5_Robustness_Checks.tex", ///
       replace booktabs label ///
       title("Robustness \& Falsification Checks: Downward Contract Mobility\label{tab:robustness}") ///
       mtitles("Baseline" "Unweighted" "Full Controls" "Fwd vs Bwd" "Lead Placebo" "Tenure 6+" "Manuf vs Non-Manuf") ///
       star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
       keep(L1_q4_wtd_mean L1_q4_sd L1_q3_wtd_mean F1_q4_wtd_mean ///
            c.L_IS_MANUF#c.L1_q4_wtd_mean c.L_IS_MANUF#c.L1_q4_sd) nocons ///
       stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
       addnotes("Dependent variable: WORK_DOWNWARD_MOB across all columns." ///
                "Col (1) weighted baseline (wgt_norm); Col (2) unweighted; Col (3) adds L1 bank, mobile, health ins., credit, and PF controls;" ///
                "Col (4) adds backward cost perception (L1_q3); Col (5) adds 1-wave future lead (F1_q4);" ///
                "Col (6) restricts to individuals observed in at least 6 waves; Col (7) estimates cross-sector DiD with State x Wave FE.")

esttab rob_base rob_unwtd rob_fullctrl rob_horserace rob_placebo rob_tenure rob_cross_sec ///
       using "$RTF_OUT/Table5_Robustness_Checks.rtf", ///
       replace label ///
       title("Robustness & Falsification Checks: Downward Contract Mobility") ///
       mtitles("Baseline" "Unweighted" "Full Controls" "Fwd vs Bwd" "Lead Placebo" "Tenure 6+" "Manuf vs Non-Manuf") ///
       star(* 0.10 ** 0.05 *** 0.01) b(%9.4f) se(%9.4f) ///
       keep(L1_q4_wtd_mean L1_q4_sd L1_q3_wtd_mean F1_q4_wtd_mean ///
            c.L_IS_MANUF#c.L1_q4_wtd_mean c.L_IS_MANUF#c.L1_q4_sd) nocons ///
       stats(N r2_within, labels("Observations" "Within R2") fmt(%12.0fc %9.4f)) ///
       addnotes("Dependent variable: WORK_DOWNWARD_MOB across all columns." ///
                "Col (1) weighted baseline (wgt_norm); Col (2) unweighted; Col (3) adds L1 bank, mobile, health ins., credit, and PF controls;" ///
                "Col (4) adds backward cost perception (L1_q3); Col (5) adds 1-wave future lead (F1_q4);" ///
                "Col (6) restricts to individuals observed in at least 6 waves; Col (7) estimates cross-sector DiD with State x Wave FE.")

// Post-process all generated .tex files so:
// 1. \\_ -> \_
// 2. [htbp] -> [H]
// 3. unescaped % -> \%
// 4. \label{tab:x\_y} -> \label{tab:x_y}
// 5. Wraps \begin{tabular}...\end{tabular} in \resizebox{\textwidth}{!}{...} so wide tables fit page width
local tex_files : dir "$TEX_OUT" files "*.tex"
foreach f of local tex_files {
    if "`f'" == "Table_Binary_Unique_Entries.tex" continue
    local fpath "$TEX_OUT/`f'"
    local tpath "$TEX_OUT/_tmp_`f'"
    cap file close fin
    cap file close fout
    file open fin  using "`fpath'", read
    file open fout using "`tpath'", write replace
    file read fin line
    while r(eof) == 0 {
        local line = subinstr(`"`line'"', "\begin{table}[htbp]", "\begin{table}[H]", .)
        local line = subinstr(`"`line'"', "\\_", "\_", .)
        local line = subinstr(`"`line'"', "\begin{tabular}", "\resizebox{\textwidth}{!}{%" + char(10) + "\begin{tabular}", .)
        local line = subinstr(`"`line'"', "\end{tabular}", "\end{tabular}%" + char(10) + "}", .)
        // Escape any unescaped % (except the trailing % on \resizebox lines)
        local line = subinstr(`"`line'"', "\resizebox{\textwidth}{!}{%", "__RBOX__", .)
        local line = subinstr(`"`line'"', "\end{tabular}%", "__ETAB__", .)
        local line = subinstr(`"`line'"', "\%", "__PCT__", .)
        local line = subinstr(`"`line'"', "%", "\%", .)
        local line = subinstr(`"`line'"', "__PCT__", "\%", .)
        local line = subinstr(`"`line'"', "__RBOX__", "\resizebox{\textwidth}{!}{%", .)
        local line = subinstr(`"`line'"', "__ETAB__", "\end{tabular}%", .)
        // Restore plain underscores inside \label{...}
        if strpos(`"`line'"', "\label{") > 0 {
            local p1 = strpos(`"`line'"', "\label{")
            local before = substr(`"`line'"', 1, `p1' - 1)
            local rest   = substr(`"`line'"', `p1', .)
            local p2 = strpos(`"`rest'"', "}")
            if `p2' > 0 {
                local lbl_part = subinstr(substr(`"`rest'"', 1, `p2'), "\_", "_", .)
                local after    = substr(`"`rest'"', `p2' + 1, .)
                local line `"`before'`lbl_part'`after'"'
            }
        }
        file write fout `"`line'"' _n
        file read fin line
    }
    file close fin
    file close fout
    copy "`tpath'" "`fpath'", replace
    erase "`tpath'"
}

// 6B. Explicit Next-Wave Attrition Test (excludes final wave 37)
cap drop ATTRIT_NEXT
gen byte ATTRIT_NEXT = missing(F.WORK_CATEGORY) if WAVE_NO < 37
label var ATTRIT_NEXT "=1 if individual is missing in wave t+1 (Waves 25-36)"

reghdfe ATTRIT_NEXT $BIES_MAIN_LAGS $BIES_MANUF_CTRL $CONTROLS_BASE [pw = wgt_norm] ///
    if L_IS_MANUF == 1, absorb(PANEL_ID STATE SEASON_FE) vce(cluster PANEL_ID L_NIC_2D_NUM)