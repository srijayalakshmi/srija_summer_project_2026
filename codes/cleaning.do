clear all
set more off

global CPHS  "C:/SRIJAYALAKSHMI/WORK/CPHS/output"
global PANEL "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Panels"
global SIP   "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Output"

global CPHS_VARS WAVE_NO YEAR HH_MEM_ID HH_ID MEM_ID STATE HR DISTRICT REGION_TYPE STRATUM PSU_ID GENDER AGE_YRS MARITAL_STATUS STATE_OF_ORIGIN RELIGION CASTE CASTE_CATEGORY EDU NATURE_OF_OCCUPATION INDUSTRY_OF_OCCUPATION OCCUPATION EMPLOYMENT_STATUS EMPLOYMENT_STATUS_SINCE_YRS EMPLOYMENT_STATUS_SINCE_MTHS EMPLOYMENT_STATUS_SINCE_DAYS TYPE_OF_EMPLOYMENT EMPLOYMENT_ARRANGEMENT PLACE_OF_WORK TIME_TO_START_WORKING HAS_BANK_AC HAS_CREDITCARD HAS_KISAN_CREDITCARD HAS_DEMAT_AC HAS_PF_AC HAS_LIC HAS_HEALTH_INS HAS_MOBILE NIC_RETURN NIC_DESCRIPTION NIC_2DIGIT NCO_RETURN NCO_DESCRIPTION NCO_4DIGIT INC_FRM_ALL_SRCS INC_FRM_WAGES INC_FRM_PENSION INC_FRM_DIVIDEND INC_FRM_INTEREST INC_FRM_FD_PF_INS INC_FRM_RENT INC_FRM_SELF_PRODN INC_FRM_PVT_TRF INC_FRM_GOVT_TRF INC_FRM_IN_KIND_GOVT_TRF INC_FRM_NGO_TRF INC_FRM_BIZ_PROFIT INC_FRM_ASSET_SALE INC_FRM_GAMBLING INC_OF_MEM_FRM_ALL_SRCS INC_OF_MEM_FRM_WAGES INC_OF_MEM_FRM_PENSION INC_OF_MEM_FRM_DIVIDEND INC_OF_MEM_FRM_INTEREST INC_OF_MEM_FRM_FD_PF_INS TOT_INC INC_OF_ALL_MEMS_FRM_ALL_SRCS INC_OF_ALL_MEMS_FRM_WAGES INC_OF_ALL_MEMS_FRM_PENSION INC_OF_ALL_MEMS_FRM_DIVIDEND INC_OF_ALL_MEMS_FRM_INTEREST INC_OF_ALL_MEMS_FRM_FD_PF_INS INC_OF_HH_FRM_ALL_SRCS INC_OF_HH_FRM_RENT INC_OF_HH_FRM_SELF_PRODN INC_OF_HH_FRM_PVT_TRF INC_OF_HH_FRM_GOVT_TRF INC_OF_HH_FRM_IN_KIND_GOVT_TRF INC_OF_HH_FRM_NGO_TRF INC_OF_HH_FRM_BIZ_PROFIT INC_OF_HH_FRM_ASSET_SALE INC_OF_HH_FRM_GAMBLING R_MEM_WGT_W MEM_WGT_W R_MEM_WGT_FOR_COUNTRY_W MEM_WGT_FOR_COUNTRY_W R_MEM_WGT_FOR_STATE_W MEM_WGT_FOR_STATE_W R_GE15_MEM_WGT_W GE15_MEM_WGT_W R_GE15_MEM_WGT_FOR_COUNTRY_W GE15_MEM_WGT_FOR_COUNTRY_W R_GE15_MEM_WGT_FOR_STATE_W GE15_MEM_WGT_FOR_STATE_W MEM_NR_W MEM_NR_FOR_COUNTRY_W MEM_NR_FOR_STATE_W GE15_MEM_NR_W GE15_MEM_NR_FOR_COUNTRY_W GE15_MEM_NR_FOR_STATE_W MEM_WGT_MS R_MEM_WGT_MS MEM_WGT_FOR_COUNTRY_MS R_MEM_WGT_FOR_COUNTRY_MS MEM_WGT_FOR_STATE_MS R_MEM_WGT_FOR_STATE_MS MEM_NR_MS MEM_NR_FOR_COUNTRY_MS MEM_NR_FOR_STATE_MS R_HH_WGT_MS HH_WGT_MS R_HH_WGT_FOR_COUNTRY_MS HH_WGT_FOR_COUNTRY_MS R_HH_WGT_FOR_STATE_MS HH_WGT_FOR_STATE_MS HH_NR_MS HH_NR_FOR_COUNTRY_MS HH_NR_FOR_STATE_MS

global CPHS_NON_WGT_VARS WAVE_NO YEAR HH_MEM_ID HH_ID MEM_ID STATE HR DISTRICT REGION_TYPE STRATUM PSU_ID GENDER AGE_YRS MARITAL_STATUS STATE_OF_ORIGIN RELIGION CASTE CASTE_CATEGORY EDU NATURE_OF_OCCUPATION INDUSTRY_OF_OCCUPATION OCCUPATION EMPLOYMENT_STATUS EMPLOYMENT_STATUS_SINCE_YRS EMPLOYMENT_STATUS_SINCE_MTHS EMPLOYMENT_STATUS_SINCE_DAYS TYPE_OF_EMPLOYMENT EMPLOYMENT_ARRANGEMENT PLACE_OF_WORK TIME_TO_START_WORKING HAS_BANK_AC HAS_CREDITCARD HAS_KISAN_CREDITCARD HAS_DEMAT_AC HAS_PF_AC HAS_LIC HAS_HEALTH_INS HAS_MOBILE NIC_RETURN NIC_DESCRIPTION NIC_2DIGIT NCO_RETURN NCO_DESCRIPTION NCO_4DIGIT INC_FRM_ALL_SRCS INC_FRM_WAGES INC_FRM_PENSION INC_FRM_DIVIDEND INC_FRM_INTEREST INC_FRM_FD_PF_INS INC_FRM_RENT INC_FRM_SELF_PRODN INC_FRM_PVT_TRF INC_FRM_GOVT_TRF INC_FRM_IN_KIND_GOVT_TRF INC_FRM_NGO_TRF INC_FRM_BIZ_PROFIT INC_FRM_ASSET_SALE INC_FRM_GAMBLING INC_OF_MEM_FRM_ALL_SRCS INC_OF_MEM_FRM_WAGES INC_OF_MEM_FRM_PENSION INC_OF_MEM_FRM_DIVIDEND INC_OF_MEM_FRM_INTEREST INC_OF_MEM_FRM_FD_PF_INS TOT_INC INC_OF_ALL_MEMS_FRM_ALL_SRCS INC_OF_ALL_MEMS_FRM_WAGES INC_OF_ALL_MEMS_FRM_PENSION INC_OF_ALL_MEMS_FRM_DIVIDEND INC_OF_ALL_MEMS_FRM_INTEREST INC_OF_ALL_MEMS_FRM_FD_PF_INS INC_OF_HH_FRM_ALL_SRCS INC_OF_HH_FRM_RENT INC_OF_HH_FRM_SELF_PRODN INC_OF_HH_FRM_PVT_TRF INC_OF_HH_FRM_GOVT_TRF INC_OF_HH_FRM_IN_KIND_GOVT_TRF INC_OF_HH_FRM_NGO_TRF INC_OF_HH_FRM_BIZ_PROFIT INC_OF_HH_FRM_ASSET_SALE INC_OF_HH_FRM_GAMBLING

global CPHS_WGT_VARS R_MEM_WGT_W MEM_WGT_W R_MEM_WGT_FOR_COUNTRY_W MEM_WGT_FOR_COUNTRY_W R_MEM_WGT_FOR_STATE_W MEM_WGT_FOR_STATE_W R_GE15_MEM_WGT_W GE15_MEM_WGT_W R_GE15_MEM_WGT_FOR_COUNTRY_W GE15_MEM_WGT_FOR_COUNTRY_W R_GE15_MEM_WGT_FOR_STATE_W GE15_MEM_WGT_FOR_STATE_W MEM_NR_W MEM_NR_FOR_COUNTRY_W MEM_NR_FOR_STATE_W GE15_MEM_NR_W GE15_MEM_NR_FOR_COUNTRY_W GE15_MEM_NR_FOR_STATE_W MEM_WGT_MS R_MEM_WGT_MS MEM_WGT_FOR_COUNTRY_MS R_MEM_WGT_FOR_COUNTRY_MS MEM_WGT_FOR_STATE_MS R_MEM_WGT_FOR_STATE_MS MEM_NR_MS MEM_NR_FOR_COUNTRY_MS MEM_NR_FOR_STATE_MS R_HH_WGT_MS HH_WGT_MS R_HH_WGT_FOR_COUNTRY_MS HH_WGT_FOR_COUNTRY_MS R_HH_WGT_FOR_STATE_MS HH_WGT_FOR_STATE_MS HH_NR_MS HH_NR_FOR_COUNTRY_MS HH_NR_FOR_STATE_MS

global BIES_SUBSTITUTE_VARS WAVE_NO YEAR CPI_ALL_ITEMS CPI_FOOD_AND_BEVERAGES CPI_MISCELLANEOUS IIP_IIP IIP_MINING IIP_MANUF IIP_ELEC CREDIT_NF_TOTAL CREDIT_AGR CREDIT_IND CREDIT_SVC CREDIT_SERVICES_TOTAL CREDIT_SERVICES_TRANSPORT_OPERAT CREDIT_SERVICES_COMPUTER_SOFTWAR CREDIT_SERVICES_TOURISM_HOTELS_A CREDIT_SERVICES_PROFESSIONAL_SER CREDIT_SERVICES_SHIPPING CREDIT_SERVICES_AVIATION CREDIT_SERVICES_TRADE_TOTAL CREDIT_SERVICES_TRADE_WHOLESALE_ CREDIT_SERVICES_TRADE_RETAIL_TRA CREDIT_SERVICES_COMMERCIAL_REAL_ CREDIT_SERVICES_NBFC_TOTAL CREDIT_SERVICES_NBFC_HFC CREDIT_SERVICES_NBFC__PFI CREDIT_SERVICES_OTHER_SERVICES WPI_SPLICED_ALL_COMMODITIES WPI_PRIMARY WPI_MANUF INF_CPI INF_FOOD INF_CORE L_INF_CPI L2_INF_CPI L_INF_FOOD L2_INF_FOOD L_INF_CORE L2_INF_CORE L_IIP_MANUF L2_IIP_MANUF L_IIP_MINING L2_IIP_MINING L_IIP_ELEC L2_IIP_ELEC L_IIP_IIP L2_IIP_IIP L_CREDIT_NF_TOTAL L2_CREDIT_NF_TOTAL L_CREDIT_IND L2_CREDIT_IND L_CREDIT_SVC L2_CREDIT_SVC L_CREDIT_AGR L2_CREDIT_AGR L_CREDIT_SERVICES_TOTAL L2_CREDIT_SERVICES_TOTAL L_WPI_MANUF L2_WPI_MANUF L_WPI_PRIMARY L2_WPI_PRIMARY L_WPI_SPLICED_ALL_COMMODITIES L2_WPI_SPLICED_ALL_COMMODITIES IIP_INDUSTRY CREDIT_INDUSTRY WPI_INPUT L_IIP_INDUSTRY L_CREDIT_INDUSTRY L_WPI_INPUT L2_IIP_INDUSTRY L2_CREDIT_INDUSTRY L2_WPI_INPUT

global BIES_VARS WAVE_NO q3_wtd_mean q4_wtd_mean q5_wtd_mean q1_net_balance q2_net_balance q4_variance q4_sd q3_down q3_unchanged q3_up_sm q3_up_mod q3_up_sig q3_up_vsig q4_down q4_unchanged q4_up_sm q4_up_mod q4_up_sig q4_up_vsig L1_q4_wtd_mean L2_q4_wtd_mean L1_q5_wtd_mean L2_q5_wtd_mean L1_q3_wtd_mean L2_q3_wtd_mean L1_q1_net_balance L2_q1_net_balance L1_q2_net_balance L2_q2_net_balance L1_q4_sd L2_q4_sd

**# PART 1: CPHS CLEANING FOR ANALYSIS
use "$CPHS/cphs_employment_income_accepted_responses_panel_clean.dta", clear

capture confirm string variable MEM_STATUS
if _rc != 0 {
    decode MEM_STATUS, gen(_mem_stat_str)
}
else {
    gen _mem_stat_str = MEM_STATUS
}
drop if inlist(strtrim(_mem_stat_str), "Emigrated", "Immigrated")
drop _mem_stat_str

capture confirm string variable EMPLOYMENT_STATUS
if _rc != 0 {
    decode EMPLOYMENT_STATUS, gen(_emp_stat_str)
}
else {
    gen _emp_stat_str = EMPLOYMENT_STATUS
}
replace _emp_stat_str = strtrim(_emp_stat_str)

capture confirm string variable EMPLOYMENT_ARRANGEMENT
if _rc != 0 {
    decode EMPLOYMENT_ARRANGEMENT, gen(_emp_arr_str)
    drop EMPLOYMENT_ARRANGEMENT
    rename _emp_arr_str EMPLOYMENT_ARRANGEMENT
}

drop if strtrim(EMPLOYMENT_ARRANGEMENT) == "NA" & _emp_stat_str == "Employed"
replace EMPLOYMENT_ARRANGEMENT = "OOWF" if strtrim(EMPLOYMENT_ARRANGEMENT) == "NA"
drop _emp_stat_str

gen byte _OOWF_FLAG = (EMPLOYMENT_ARRANGEMENT == "OOWF")
bysort HH_MEM_ID: egen byte _ALWAYS_OOWF = min(_OOWF_FLAG)
drop if _ALWAYS_OOWF == 1
drop _OOWF_FLAG _ALWAYS_OOWF

sort HH_MEM_ID WAVE_NO

local inc_vars INC_FRM_ALL_SRCS INC_FRM_WAGES INC_FRM_PENSION INC_FRM_DIVIDEND ///
               INC_FRM_INTEREST INC_FRM_FD_PF_INS INC_FRM_RENT INC_FRM_SELF_PRODN ///
               INC_FRM_PVT_TRF INC_FRM_GOVT_TRF INC_FRM_IN_KIND_GOVT_TRF ///
               INC_FRM_NGO_TRF INC_FRM_BIZ_PROFIT INC_FRM_ASSET_SALE INC_FRM_GAMBLING

foreach v of local inc_vars {
    drop if `v' < 0 & !missing(`v')
}

tab EMPLOYMENT_ARRANGEMENT, missing

keep $CPHS_VARS
order $CPHS_VARS
save "$PANEL/CPHS_panel.dta", replace

**# PART 2: BIES SUBSTITUTES (WAVE-LEVEL MACRO PREP)
import delimited "$PANEL/YoY_BIES_substitutes_full.csv", clear case(upper)

keep WAVE_NO YEAR CPI_ALL_ITEMS CPI_MISCELLANEOUS CPI_FOOD_AND_BEVERAGES ///
     IIP_IIP IIP_ECON_ACT_MANUFACTURING IIP_ECON_ACT_MINING_AND_RELATED IIP_ECON_ACT_ELECTRICITY ///
     CREDIT_NON_FOOD_TOTAL CREDIT_NON_FOOD_AGRICULTURE CREDIT_NON_FOOD_INDUSTRY CREDIT_NON_FOOD_SERVICES ///
     CREDIT_SERVICES_TOTAL CREDIT_SERVICES_TRANSPORT_OPERAT CREDIT_SERVICES_COMPUTER_SOFTWAR ///
     CREDIT_SERVICES_TOURISM_HOTELS_A CREDIT_SERVICES_PROFESSIONAL_SER CREDIT_SERVICES_SHIPPING ///
     CREDIT_SERVICES_AVIATION CREDIT_SERVICES_TRADE_TOTAL CREDIT_SERVICES_TRADE_WHOLESALE_ ///
     CREDIT_SERVICES_TRADE_RETAIL_TRA CREDIT_SERVICES_COMMERCIAL_REAL_ CREDIT_SERVICES_NBFC_TOTAL ///
     CREDIT_SERVICES_NBFC_HFC CREDIT_SERVICES_NBFC__PFI CREDIT_SERVICES_OTHER_SERVICES ///
     WPI_SPLICED_ALL_COMMODITIES WPI_MANUFACTURED_PRODUCTS WPI_PRIMARY_TOTAL

rename IIP_ECON_ACT_MANUFACTURING            IIP_MANUF
rename IIP_ECON_ACT_MINING_AND_RELATED     IIP_MINING
rename IIP_ECON_ACT_ELECTRICITY            IIP_ELEC
rename CREDIT_NON_FOOD_INDUSTRY              CREDIT_IND
rename CREDIT_NON_FOOD_SERVICES              CREDIT_SVC
rename CREDIT_NON_FOOD_AGRICULTURE           CREDIT_AGR
rename CREDIT_NON_FOOD_TOTAL                 CREDIT_NF_TOTAL
rename WPI_MANUFACTURED_PRODUCTS             WPI_MANUF
rename WPI_PRIMARY_TOTAL                     WPI_PRIMARY

label var IIP_IIP                      "General IIP YoY %"
label var IIP_MANUF                    "Manufacturing IIP YoY %"
label var IIP_MINING                   "Mining & Quarrying IIP YoY %"
label var IIP_ELEC                     "Electricity IIP YoY %"
label var CREDIT_SERVICES_NBFC_HFC     "Bank credit to Housing Finance Companies (HFCs) YoY %"
label var CREDIT_SERVICES_NBFC__PFI    "Bank credit to Public Financial Institutions (PFIs) YoY %"

gen double INF_CPI  = CPI_ALL_ITEMS
gen double INF_FOOD = CPI_FOOD_AND_BEVERAGES
gen double INF_CORE = CPI_MISCELLANEOUS
label var INF_CPI  "CPI All Items YoY %"
label var INF_FOOD "CPI Food & Beverages YoY %"
label var INF_CORE "CPI Miscellaneous (core proxy) YoY %"

// Generate lags at wave level before merging to worker panel
tsset WAVE_NO
sort WAVE_NO
foreach v in INF_CPI INF_FOOD INF_CORE IIP_MANUF IIP_MINING IIP_ELEC IIP_IIP CREDIT_NF_TOTAL CREDIT_IND CREDIT_SVC CREDIT_AGR CREDIT_SERVICES_TOTAL WPI_MANUF WPI_PRIMARY WPI_SPLICED_ALL_COMMODITIES {
    gen double L_`v'  = L.`v'
    gen double L2_`v' = L2.`v'
}

label var L_INF_CPI                       "1-wave lag: CPI All Items YoY %"
label var L2_INF_CPI                      "2-wave lag: CPI All Items YoY %"
label var L_INF_FOOD                      "1-wave lag: CPI Food & Beverages YoY %"
label var L2_INF_FOOD                     "2-wave lag: CPI Food & Beverages YoY %"
label var L_INF_CORE                      "1-wave lag: CPI Miscellaneous (core proxy) YoY %"
label var L2_INF_CORE                     "2-wave lag: CPI Miscellaneous (core proxy) YoY %"
label var L_IIP_MANUF                     "1-wave lag: Manufacturing IIP YoY %"
label var L2_IIP_MANUF                    "2-wave lag: Manufacturing IIP YoY %"
label var L_IIP_MINING                    "1-wave lag: Mining & Quarrying IIP YoY %"
label var L2_IIP_MINING                   "2-wave lag: Mining & Quarrying IIP YoY %"
label var L_IIP_ELEC                      "1-wave lag: Electricity IIP YoY %"
label var L2_IIP_ELEC                     "2-wave lag: Electricity IIP YoY %"
label var L_IIP_IIP                       "1-wave lag: General IIP YoY %"
label var L2_IIP_IIP                      "2-wave lag: General IIP YoY %"
label var L_CREDIT_NF_TOTAL               "1-wave lag: Total non-food bank credit YoY %"
label var L2_CREDIT_NF_TOTAL              "2-wave lag: Total non-food bank credit YoY %"
label var L_CREDIT_IND                    "1-wave lag: Non-food bank credit to industry YoY %"
label var L2_CREDIT_IND                   "2-wave lag: Non-food bank credit to industry YoY %"
label var L_CREDIT_SVC                    "1-wave lag: Non-food bank credit to services YoY %"
label var L2_CREDIT_SVC                   "2-wave lag: Non-food bank credit to services YoY %"
label var L_CREDIT_AGR                    "1-wave lag: Non-food bank credit to agriculture YoY %"
label var L2_CREDIT_AGR                   "2-wave lag: Non-food bank credit to agriculture YoY %"
label var L_CREDIT_SERVICES_TOTAL         "1-wave lag: Total services bank credit YoY %"
label var L2_CREDIT_SERVICES_TOTAL        "2-wave lag: Total services bank credit YoY %"
label var L_WPI_MANUF                     "1-wave lag: WPI Manufactured Products YoY %"
label var L2_WPI_MANUF                    "2-wave lag: WPI Manufactured Products YoY %"
label var L_WPI_PRIMARY                   "1-wave lag: WPI Primary Articles YoY %"
label var L2_WPI_PRIMARY                  "2-wave lag: WPI Primary Articles YoY %"
label var L_WPI_SPLICED_ALL_COMMODITIES   "1-wave lag: WPI All Commodities YoY %"
label var L2_WPI_SPLICED_ALL_COMMODITIES  "2-wave lag: WPI All Commodities YoY %"

save "$PANEL/BIES_substitutes.dta", replace

**# PART 3: BIES DATA
import delimited "$PANEL/BIES.csv", varnames(1) clear

rename (much_less_than_normal somewhat_less_than_normal about_normal somewhat_greater_than_normal much_greater_than_normal) (q1_much_less q1_smwt_less q1_normal q1_smwt_more q1_much_more)

rename (v9 v10 v11 v12 v13) (q2_much_less q2_smwt_less q2_normal q2_smwt_more q2_much_more)

rename (down__1 about_unchanged_1_to_1 up_somewhat_11_to_3 up_moderately_31_to_6 up_significantly_61_to_10 up_very_significantly___10) (q3_down q3_unchanged q3_up_sm q3_up_mod q3_up_sig q3_up_vsig)

rename (less_than_1 v23 v24 v25 v26 _10) (q4_down q4_unchanged q4_up_sm q4_up_mod q4_up_sig q4_up_vsig)

rename (v29 _to_2 v31 v32 v33 v34 v35 v36 v37) (q5_lt_neg1 q5_1to2 q5_2to3 q5_3to4 q5_4to5 q5_5to6 q5_6to7 q5_7to8 q5_gt8)

drop question_no v8 v14 v21 v28

// STRIP PERCENT SIGNS AND CONVERT TO NUMERIC
foreach var of varlist q1_* q2_* q3_* q4_* q5_* {
    replace `var' = subinstr(`var', "%", "", .)
    destring `var', replace force
    replace `var' = `var' / 100 if !missing(`var')
}

// PARSE MONTH-YEAR STRING INTO STATA DATE
gen str_month = month

gen bies_date = monthly(month, "M20Y")
format bies_date %tm
label var bies_date "BIES survey month (Stata monthly date)"

drop if missing(bies_date)

gen bies_year  = year(dofm(bies_date))
gen bies_month = month(dofm(bies_date))

assert !missing(bies_date)
sort bies_date

// CONSTRUCT BIES EXPECTATION INDICES (WEIGHTED MEANS)
gen q3_wtd_mean = (-2) * q3_down + (0)  * q3_unchanged + (2)  * q3_up_sm + (4.5)* q3_up_mod + (8)  * q3_up_sig + (12) * q3_up_vsig
label var q3_wtd_mean "BIES Q3: Wtd mean current cost change (%) — backward-looking"

gen q4_wtd_mean = (-2) * q4_down + (0)  * q4_unchanged + (2)  * q4_up_sm + (4.5)* q4_up_mod + (8)  * q4_up_sig + (12) * q4_up_vsig
label var q4_wtd_mean "BIES Q4: Wtd mean forward cost expectation (%) — 12-month ahead"

gen q5_wtd_mean = (-1.5) * q5_lt_neg1 + (1.5)  * q5_1to2 + (2.55) * q5_2to3 + (3.55) * q5_3to4 + (4.55) * q5_4to5 + (5.55) * q5_5to6 + (6.55) * q5_6to7 + (7.55) * q5_7to8 + (9)    * q5_gt8
label var q5_wtd_mean "BIES Q5: Wtd mean CPI expectation (%) — alternate months only"

// PROFIT MARGIN NET BALANCE (Q1)
gen q1_net_balance = (q1_smwt_more + q1_much_more) - (q1_smwt_less + q1_much_less)
label var q1_net_balance "BIES Q1: Profit margin net balance (% more minus % less)"

// SALES NET BALANCE (Q2)
gen q2_net_balance = (q2_smwt_more + q2_much_more) - (q2_smwt_less + q2_much_less)
label var q2_net_balance "BIES Q2: Sales level net balance (% more minus % less)"

// UNCERTAINTY MEASURE — VARIANCE OF Q4 DISTRIBUTION
gen q4_ex2 = (4)    * q4_down       ///
           + (0)    * q4_unchanged   ///
           + (4)    * q4_up_sm       ///
           + (20.25)* q4_up_mod      ///
           + (64)   * q4_up_sig      ///
           + (144)  * q4_up_vsig

gen q4_variance = q4_ex2 - (q4_wtd_mean^2)
gen q4_sd       = sqrt(q4_variance)
label var q4_variance "BIES Q4: Variance of forward cost expectation distribution"
label var q4_sd       "BIES Q4: Std dev of forward cost expectation (uncertainty measure)"
drop q4_ex2

gen period_within_year = ceil(bies_month / 4)

gen WAVE_NO = 3 * (bies_year - 2014) + period_within_year
label var WAVE_NO "CPHS wave number assigned to this BIES month"

bysort WAVE_NO: gen n_bies_months = _N
label var n_bies_months "Number of BIES months averaged into this wave"

collapse (mean)  q3_wtd_mean q4_wtd_mean q5_wtd_mean q1_net_balance q2_net_balance q4_variance q4_sd q3_down q3_unchanged q3_up_sm q3_up_mod q3_up_sig q3_up_vsig q4_down q4_unchanged q4_up_sm q4_up_mod q4_up_sig q4_up_vsig (max) n_bies_months, by(WAVE_NO)

label var q3_wtd_mean      "Wave-avg BIES Q3: backward cost change (%)"
label var q4_wtd_mean      "Wave-avg BIES Q4: forward cost expectation (%)"
label var q5_wtd_mean      "Wave-avg BIES Q5: CPI inflation expectation (%)"
label var q1_net_balance   "Wave-avg BIES Q1: profit margin net balance"
label var q2_net_balance   "Wave-avg BIES Q2: sales net balance"
label var q4_variance      "Wave-avg BIES Q4: cost expectation variance"
label var q4_sd            "Wave-avg BIES Q4: cost expectation std dev (uncertainty)"

label var q3_down          "Wave-avg BIES Q3 share: current cost down >1%"
label var q3_unchanged     "Wave-avg BIES Q3 share: current cost unchanged (-1% to 1%)"
label var q3_up_sm         "Wave-avg BIES Q3 share: current cost up somewhat (1.1% to 3%)"
label var q3_up_mod        "Wave-avg BIES Q3 share: current cost up moderately (3.1% to 6%)"
label var q3_up_sig        "Wave-avg BIES Q3 share: current cost up significantly (6.1% to 10%)"
label var q3_up_vsig       "Wave-avg BIES Q3 share: current cost up very significantly (>10%)"

label var q4_down          "Wave-avg BIES Q4 share: forward cost down >1%"
label var q4_unchanged     "Wave-avg BIES Q4 share: forward cost unchanged (-1% to 1%)"
label var q4_up_sm         "Wave-avg BIES Q4 share: forward cost up somewhat (1.1% to 3%)"
label var q4_up_mod        "Wave-avg BIES Q4 share: forward cost up moderately (3.1% to 6%)"
label var q4_up_sig        "Wave-avg BIES Q4 share: forward cost up significantly (6.1% to 10%)"
label var q4_up_vsig       "Wave-avg BIES Q4 share: forward cost up very significantly (>10%)"

gen bies_partial = (n_bies_months < 3)
label var bies_partial "=1 if fewer than 3 BIES months averaged into wave"

tsset WAVE_NO

sort WAVE_NO
foreach var in q4_wtd_mean q5_wtd_mean q3_wtd_mean q1_net_balance q2_net_balance q4_sd {
    gen L1_`var' = L.`var'
    gen L2_`var' = L2.`var'
}

label var L1_q4_wtd_mean    "1-wave lag: BIES Q4 forward cost expectation (%)"
label var L2_q4_wtd_mean    "2-wave lag: BIES Q4 forward cost expectation (%)"
label var L1_q5_wtd_mean    "1-wave lag: BIES Q5 CPI inflation expectation (%)"
label var L2_q5_wtd_mean    "2-wave lag: BIES Q5 CPI inflation expectation (%)"
label var L1_q3_wtd_mean    "1-wave lag: BIES Q3 backward cost change (%)"
label var L2_q3_wtd_mean    "2-wave lag: BIES Q3 backward cost change (%)"
label var L1_q1_net_balance "1-wave lag: BIES Q1 profit margin net balance"
label var L2_q1_net_balance "2-wave lag: BIES Q1 profit margin net balance"
label var L1_q2_net_balance "1-wave lag: BIES Q2 sales net balance"
label var L2_q2_net_balance "2-wave lag: BIES Q2 sales net balance"
label var L1_q4_sd          "1-wave lag: BIES Q4 cost expectation std dev (uncertainty)"
label var L2_q4_sd          "2-wave lag: BIES Q4 cost expectation std dev (uncertainty)"

drop n_bies_months bies_partial

keep $BIES_VARS
order $BIES_VARS
save "$PANEL/BIES_wave_level.dta", replace

**# PART 4: MERGE DATASETS & CONSTRUCT INDUSTRY-MATCHED MACRO VARIABLES
use "$PANEL/CPHS_panel.dta", clear

merge m:1 WAVE_NO using "$PANEL/BIES_substitutes.dta", keep(master match) nogen
merge m:1 WAVE_NO using "$PANEL/BIES_wave_level.dta", keep(master match) nogen

// Safely extract numeric 2-digit NIC code whether NIC_2DIGIT is string, raw numeric, or value-labeled
capture confirm string variable NIC_2DIGIT
if _rc == 0 {
    gen str2 _nic2_str = substr(strtrim(NIC_2DIGIT), 1, 2) if regexm(strtrim(NIC_2DIGIT), "^[0-9][0-9]")
    destring _nic2_str, gen(NIC_DIV_CODE) force
    drop _nic2_str
}
else {
    local _nic_lbl : value label NIC_2DIGIT
    if "`_nic_lbl'" != "" {
        decode NIC_2DIGIT, gen(_nic2_dec)
        gen str2 _nic2_str = substr(strtrim(_nic2_dec), 1, 2) if regexm(strtrim(_nic2_dec), "^[0-9][0-9]")
        destring _nic2_str, gen(NIC_DIV_CODE) force
        drop _nic2_dec _nic2_str
    }
    else {
        gen NIC_DIV_CODE = NIC_2DIGIT
    }
}
replace NIC_DIV_CODE = . if !inrange(NIC_DIV_CODE, 1, 99)

foreach p in "" "L_" "L2_" {
    // IIP matching: Manufacturing (10-33), Mining (05-09), Electricity (35), General fallback
    gen double `p'IIP_INDUSTRY = .
    replace `p'IIP_INDUSTRY = `p'IIP_MANUF  if inrange(NIC_DIV_CODE, 10, 33)
    replace `p'IIP_INDUSTRY = `p'IIP_MINING if inrange(NIC_DIV_CODE, 5, 9)
    replace `p'IIP_INDUSTRY = `p'IIP_ELEC   if NIC_DIV_CODE == 35
    replace `p'IIP_INDUSTRY = `p'IIP_IIP    if missing(`p'IIP_INDUSTRY)

    // Bank credit matching: Industry (05-43), Services (45-99), Agriculture (01-03), Non-food total fallback
    gen double `p'CREDIT_INDUSTRY = .
    replace `p'CREDIT_INDUSTRY = `p'CREDIT_IND      if inrange(NIC_DIV_CODE, 5, 43)
    replace `p'CREDIT_INDUSTRY = `p'CREDIT_SVC      if inrange(NIC_DIV_CODE, 45, 99)
    replace `p'CREDIT_INDUSTRY = `p'CREDIT_AGR      if inrange(NIC_DIV_CODE, 1, 3)
    replace `p'CREDIT_INDUSTRY = `p'CREDIT_NF_TOTAL if missing(`p'CREDIT_INDUSTRY)

    // WPI input matching: Manufacturing (10-33), Primary/Agriculture & Mining (01-09), All commodities fallback
    gen double `p'WPI_INPUT = .
    replace `p'WPI_INPUT = `p'WPI_MANUF                   if inrange(NIC_DIV_CODE, 10, 33)
    replace `p'WPI_INPUT = `p'WPI_PRIMARY                 if inrange(NIC_DIV_CODE, 1, 3) | inrange(NIC_DIV_CODE, 5, 9)
    replace `p'WPI_INPUT = `p'WPI_SPLICED_ALL_COMMODITIES if missing(`p'WPI_INPUT)
}

label var IIP_INDUSTRY    "IIP growth matched to worker NIC industry"
label var L_IIP_INDUSTRY  "1-wave lag: industry IIP growth"
label var L2_IIP_INDUSTRY "2-wave lag: industry IIP growth"

label var CREDIT_INDUSTRY    "Bank credit growth matched to worker industry"
label var L_CREDIT_INDUSTRY  "1-wave lag: bank credit industry growth"
label var L2_CREDIT_INDUSTRY "2-wave lag: bank credit industry growth"

label var WPI_INPUT    "WPI input cost matched to worker industry"
label var L_WPI_INPUT  "1-wave lag: WPI input cost inflation"
label var L2_WPI_INPUT "2-wave lag: WPI input cost inflation"

drop NIC_DIV_CODE

egen double PANEL_ID = group(HH_MEM_ID)
label var PANEL_ID "Numeric panel ID generated from HH_MEM_ID"
xtset PANEL_ID WAVE_NO, delta(1)

sort HH_MEM_ID WAVE_NO

order PANEL_ID $CPHS_NON_WGT_VARS $BIES_SUBSTITUTE_VARS $BIES_VARS $CPHS_WGT_VARS

**# PART 5: NEW EMPLOYMENT VARIABLE AND ITS RANKING

// Safely extract trimmed string values for EMPLOYMENT_ARRANGEMENT and NATURE_OF_OCCUPATION
capture confirm string variable EMPLOYMENT_ARRANGEMENT
if _rc != 0 {
    decode EMPLOYMENT_ARRANGEMENT, gen(_emp_arr)
}
else {
    gen _emp_arr = EMPLOYMENT_ARRANGEMENT
}
replace _emp_arr = strtrim(_emp_arr)

capture confirm string variable NATURE_OF_OCCUPATION
if _rc != 0 {
    decode NATURE_OF_OCCUPATION, gen(_nat_occ)
}
else {
    gen _nat_occ = NATURE_OF_OCCUPATION
}
replace _nat_occ = strtrim(_nat_occ)

// Construct the new ranked classification variable (1=Formal, 2=Self-Employed, 3=Informal, 4=Unemployed, 5=OOWF)
cap drop WORK_CATEGORY
gen byte WORK_CATEGORY = .

// Rank 1: Formal (covers both old and new CPHS string labels)
replace WORK_CATEGORY = 1 if inlist(_emp_arr, "Permanently Salaried", "Salaried - Permanent", "Salaried - Regular")

// Rank 2: Self-Employed
replace WORK_CATEGORY = 2 if inlist(_emp_arr, "Self-Employed on a Digital Platform", "Self-employed not on digital platform", "Self-employed")

// Rank 3: Informal (covers both old and new CPHS string labels)
replace WORK_CATEGORY = 3 if inlist(_emp_arr, "Daily Wage Labour", "Daily Wage worker/ Casual labour", "Temporary Salaried not on a Digital Platform", "Temporary Salaried on a Digital Platform", "Salaried - Temporary", "Salaried - Temporary, not on digital platform")

// Rank 5: OOWF (based on NATURE_OF_OCCUPATION)
replace WORK_CATEGORY = 5 if inlist(_nat_occ, "Home Maker", "Student", "Retired/Aged", "NonSchooling Child", "Unoccupied")

// Rank 4: Unemployed (only where EMPLOYMENT_ARRANGEMENT is "OOWF" AND not already assigned OOWF above)
replace WORK_CATEGORY = 4 if _emp_arr == "OOWF" & missing(WORK_CATEGORY)

// Attach explicit 1-5 ranking value labels and variable label
label define work_cat_lbl 1 "Formal" 2 "Self-Employed" 3 "Informal" 4 "Unemployed" 5 "OOWF", replace
label values WORK_CATEGORY work_cat_lbl
label var WORK_CATEGORY "Worker formality & labour force category (1=Formal to 5=OOWF)"

drop _emp_arr _nat_occ

// Verify the distribution across waves and source variables
tab WAVE_NO WORK_CATEGORY, missing

order WORK_CATEGORY, after(EMPLOYMENT_ARRANGEMENT)

**# PART 6: NCO RANKING

// Safely extract trimmed string values for NCO_4DIGIT (handles string, value-labeled numeric, or raw 4-digit numeric)
capture confirm string variable NCO_4DIGIT
if _rc == 0 {
    gen _nco_str = NCO_4DIGIT
}
else {
    local _nco_lbl : value label NCO_4DIGIT
    if "`_nco_lbl'" != "" {
        decode NCO_4DIGIT, gen(_nco_str)
    }
    else {
        tostring NCO_4DIGIT, gen(_nco_str) format(%04.0f)
        replace _nco_str = "" if _nco_str == "."
    }
}
replace _nco_str = strtrim(_nco_str)

// Extract 1-digit NCO major division (1 to 9; ignores "X", "NA", "0")
gen str1 _nco_1d_str = substr(_nco_str, 1, 1) if regexm(_nco_str, "^[1-9]")
destring _nco_1d_str, gen(NCO_DIV_1) force
label var NCO_DIV_1 "1-digit NCO major division (1=Managers to 9=Elementary)"

// Construct ranked NCO skill/task tier (1=High-Skill to 3=Elementary, aligned with WORK_CATEGORY)
cap drop NCO_TIER
gen byte NCO_TIER = .

// Rank 1: High-Skill / Non-Routine Cognitive (Managers, Professionals, Associate Professionals)
replace NCO_TIER = 1 if inlist(NCO_DIV_1, 1, 2, 3)

// Rank 2: Middle-Skill / Routine Cognitive, Sales, Skilled Agri, Craft & Machine Operators
replace NCO_TIER = 2 if inlist(NCO_DIV_1, 4, 5, 6, 7, 8)

// Rank 3: Low-Skill / Elementary Occupations
replace NCO_TIER = 3 if NCO_DIV_1 == 9

// Restrict NCO_TIER to employed workers (WORK_CATEGORY 1 to 3)
replace NCO_TIER = . if !inrange(WORK_CATEGORY, 1, 3)

label define nco_tier_lbl 1 "High-Skill (NCO 1-3)" 2 "Middle-Skill (NCO 4-8)" 3 "Elementary (NCO 9)", replace
label values NCO_TIER nco_tier_lbl
label var NCO_TIER "Ranked NCO skill/task tier (1=High-Skill to 3=Elementary)"

drop _nco_str _nco_1d_str

tab NCO_DIV_1 WORK_CATEGORY, missing
tab NCO_TIER WORK_CATEGORY, missing

order NCO_DIV_1 NCO_TIER, after(NCO_4DIGIT)

**# PART 7: NIC RANKING (2-DIGIT LEVEL)

// Extract clean numeric 2-digit NIC code (1 to 99), handling string, numeric, or value-labeled variables
capture confirm string variable NIC_2DIGIT
if _rc == 0 {
    gen str2 _nic2_str = substr(strtrim(NIC_2DIGIT), 1, 2) if regexm(strtrim(NIC_2DIGIT), "^[0-9][0-9]")
    destring _nic2_str, gen(_nic2) force
    drop _nic2_str
}
else {
    local _nic_lbl : value label NIC_2DIGIT
    if "`_nic_lbl'" != "" {
        decode NIC_2DIGIT, gen(_nic2_dec)
        gen str2 _nic2_str = substr(strtrim(_nic2_dec), 1, 2) if regexm(strtrim(_nic2_dec), "^[0-9][0-9]")
        destring _nic2_str, gen(_nic2) force
        drop _nic2_dec _nic2_str
    }
    else {
        gen _nic2 = NIC_2DIGIT
    }
}
replace _nic2 = . if !inrange(_nic2, 1, 99)

// Identify baseline wave (Wave 25 if valid employed NICs & NCOs exist there, else earliest valid wave)
quietly summarize WAVE_NO if inrange(WORK_CATEGORY, 1, 3) & !missing(_nic2) & !missing(NCO_TIER) & !missing(GE15_MEM_WGT_FOR_COUNTRY_W)
local base_wave = r(min)
display "Baseline wave used for NIC_TIER ranking: `base_wave'"

// Empirical Baseline Ranking (Formal Share + High-Skill Share Composite)
preserve
    keep if WAVE_NO == `base_wave' & inrange(WORK_CATEGORY, 1, 3) & !missing(_nic2) & !missing(GE15_MEM_WGT_FOR_COUNTRY_W)

    gen byte _is_formal    = (WORK_CATEGORY == 1)
    gen byte _is_highskill = (NCO_TIER == 1) if !missing(NCO_TIER)

    collapse (mean) nic_formal_sh = _is_formal ///
                    nic_skill_sh  = _is_highskill ///
             (rawsum) nic_n_obs   = _is_formal ///
             [pw = GE15_MEM_WGT_FOR_COUNTRY_W], by(_nic2)

    // Standardize both industry shares across 2-digit NICs (z-scores) and combine safely via rowmean
    egen _z_formal = std(nic_formal_sh)
    egen _z_skill  = std(nic_skill_sh)
    egen double NIC_INST_INDEX = rowmean(_z_formal _z_skill)
    label var NIC_INST_INDEX "Baseline NIC institutional & skill intensity index (z-score)"

    // Rank 2-digit NICs into 3 tiers (1 = High Formality/Skill Intensity to 3 = Low)
    quietly count if !missing(NIC_INST_INDEX)
    if r(N) >= 3 {
        xtile _nic_tercile = NIC_INST_INDEX, nq(3)
        gen byte NIC_TIER = 4 - _nic_tercile
    }
    else {
        gen byte NIC_TIER = .
    }
    label var NIC_TIER "Ranked 2-digit NIC institutional/skill tier (1=High to 3=Low)"

    keep _nic2 nic_formal_sh nic_skill_sh NIC_INST_INDEX NIC_TIER
    tempfile nic_ranks
    save `nic_ranks', replace
restore

// Merge time-invariant baseline NIC ranking back onto all waves
cap drop nic_formal_sh nic_skill_sh NIC_INST_INDEX NIC_TIER
merge m:1 _nic2 using `nic_ranks', keep(master match) nogen

label var nic_formal_sh  "Baseline NIC formal employment share"
label var nic_skill_sh   "Baseline NIC high-skill occupation share"
label var NIC_INST_INDEX "Baseline NIC institutional & skill intensity index"
label var NIC_TIER       "Ranked 2-digit NIC institutional/skill tier (1=High to 3=Low)"

label define nic_tier_lbl 1 "High Institutional/Skill NIC" 2 "Medium/Mixed NIC" 3 "Low/Informal-Dominated NIC", replace
label values NIC_TIER nic_tier_lbl

// Structural Market Orientation / Expectation Salience (Consumer-Facing vs. Upstream B2B)
// 1 = Consumer-Facing & Essential Retail/Services (high household lagged CPI/food salience)
// 2 = Commercial Services & Mixed/Light Manufacturing
// 3 = Upstream, Capital & Intermediate B2B Industries (high firm forward BIES cost salience)
cap drop NIC_SALIENCE
gen byte NIC_SALIENCE = .

// Tier 1: Consumer-Facing & Essential Retail/Services
replace NIC_SALIENCE = 1 if inlist(_nic2, 10, 11, 14, 47, 49, 55, 56, 95, 96, 97)

// Tier 3: Upstream, Capital & Intermediate B2B Industries
replace NIC_SALIENCE = 3 if inrange(_nic2, 5, 9) | inlist(_nic2, 19, 20, 23, 24, 25, 28, 29, 30, 35, 36, 37, 38, 39) | inrange(_nic2, 41, 43)

// Tier 2: Primary Agri, Commercial Services & Mixed/Light Manufacturing (all remaining valid NICs)
replace NIC_SALIENCE = 2 if missing(NIC_SALIENCE) & !missing(_nic2)

// Restrict NIC rankings to employed workers (WORK_CATEGORY 1 to 3)
replace NIC_TIER     = . if !inrange(WORK_CATEGORY, 1, 3)
replace NIC_SALIENCE = . if !inrange(WORK_CATEGORY, 1, 3)

label define nic_sal_lbl 1 "Consumer-Facing (Household Salience)" 2 "Mixed / Commercial Services" 3 "Upstream / B2B (Firm Salience)", replace
label values NIC_SALIENCE nic_sal_lbl
label var NIC_SALIENCE "2-digit NIC market orientation (1=Consumer-Facing to 3=Upstream B2B)"

// Verify NIC rankings across worker categories and skill tiers
tab NIC_TIER WORK_CATEGORY, missing
tab NIC_TIER NCO_TIER, missing
tab NIC_SALIENCE WORK_CATEGORY, missing

drop _nic2 nic_formal_sh nic_skill_sh

order NIC_INST_INDEX NIC_TIER NIC_SALIENCE, after(NIC_2DIGIT)

**# PART 8: WAVE-TO-WAVE MOBILITY VARIABLES

cap drop L_WORK_CATEGORY WORK_UPWARD_MOB WORK_DOWNWARD_MOB WORK_SWITCH ///
         FORMAL_TO_INFORMAL INFORMAL_TO_FORMAL ///
         FORMAL_TO_SELFEMP SELFEMP_TO_FORMAL INFORMAL_TO_SELFEMP SELFEMP_TO_INFORMAL ///
         NONEMP_TO_FORMAL NONEMP_TO_SELFEMP NONEMP_TO_INFORMAL ///
         FORMAL_TO_NONEMP SELFEMP_TO_NONEMP INFORMAL_TO_NONEMP ///
         JOB_ENTRY JOB_LOSS ///
         L_NCO_TIER OCC_UPWARD_MOB OCC_DOWNWARD_MOB NCO_DIV_SWITCH ///
         L_NIC_TIER NIC_UPWARD_MOB NIC_DOWNWARD_MOB NIC_2D_SWITCH SALIENCE_SWITCH ///
         JOINT_UPWARD_MOB WORK_ONLY_UP_MOB OCC_ONLY_UP_MOB ///
         JOINT_DOWNWARD_MOB WORK_ONLY_DOWN_MOB OCC_ONLY_DOWN_MOB

// Ensure numeric 2-digit NIC code (NIC_2D_NUM) exists even if Part 7 dropped _nic2
capture confirm variable NIC_2D_NUM
if _rc != 0 {
    capture confirm string variable NIC_2DIGIT
    if _rc == 0 {
        gen str2 _nic2_str = substr(strtrim(NIC_2DIGIT), 1, 2) if regexm(strtrim(NIC_2DIGIT), "^[0-9][0-9]")
        destring _nic2_str, gen(NIC_2D_NUM) force
        drop _nic2_str
    }
    else {
        local _nic_lbl : value label NIC_2DIGIT
        if "`_nic_lbl'" != "" {
            decode NIC_2DIGIT, gen(_nic2_dec)
            gen str2 _nic2_str = substr(strtrim(_nic2_dec), 1, 2) if regexm(strtrim(_nic2_dec), "^[0-9][0-9]")
            destring _nic2_str, gen(NIC_2D_NUM) force
            drop _nic2_dec _nic2_str
        }
        else {
            gen NIC_2D_NUM = NIC_2DIGIT
        }
    }
    replace NIC_2D_NUM = . if !inrange(NIC_2D_NUM, 1, 99)
    label var NIC_2D_NUM "Numeric 2-digit NIC division code (1 to 99)"
    order NIC_2D_NUM, after(NIC_2DIGIT)
}

// Re-assert panel structure so L. strictly compares consecutive waves (t vs t-1) within PANEL_ID
xtset PANEL_ID WAVE_NO, delta(1)

// Employment Formality & Labour Force Mobility (WORK_CATEGORY: 1=Formal, 2=Self-Employed, 3=Informal, 4=Unemployed, 5=OOWF)
gen byte L_WORK_CATEGORY = L.WORK_CATEGORY
label values L_WORK_CATEGORY work_cat_lbl
label var L_WORK_CATEGORY "1-wave lag: worker formality & labour force category"

gen byte WORK_UPWARD_MOB   = (WORK_CATEGORY < L_WORK_CATEGORY)  if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte WORK_DOWNWARD_MOB = (WORK_CATEGORY > L_WORK_CATEGORY)  if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte WORK_SWITCH       = (WORK_CATEGORY != L_WORK_CATEGORY) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)

// Between-employment transitions (1 <-> 2 <-> 3)
gen byte FORMAL_TO_INFORMAL  = (L_WORK_CATEGORY == 1 & WORK_CATEGORY == 3) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte INFORMAL_TO_FORMAL  = (L_WORK_CATEGORY == 3 & WORK_CATEGORY == 1) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte FORMAL_TO_SELFEMP   = (L_WORK_CATEGORY == 1 & WORK_CATEGORY == 2) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte SELFEMP_TO_FORMAL   = (L_WORK_CATEGORY == 2 & WORK_CATEGORY == 1) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte INFORMAL_TO_SELFEMP = (L_WORK_CATEGORY == 3 & WORK_CATEGORY == 2) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte SELFEMP_TO_INFORMAL = (L_WORK_CATEGORY == 2 & WORK_CATEGORY == 3) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)

// Entries from non-employment (4/5 -> 1, 2, 3)
gen byte NONEMP_TO_FORMAL    = (inlist(L_WORK_CATEGORY, 4, 5) & WORK_CATEGORY == 1) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte NONEMP_TO_SELFEMP   = (inlist(L_WORK_CATEGORY, 4, 5) & WORK_CATEGORY == 2) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte NONEMP_TO_INFORMAL  = (inlist(L_WORK_CATEGORY, 4, 5) & WORK_CATEGORY == 3) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)

// Exits to non-employment (1, 2, 3 -> 4/5)
gen byte FORMAL_TO_NONEMP    = (L_WORK_CATEGORY == 1 & inlist(WORK_CATEGORY, 4, 5)) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte SELFEMP_TO_NONEMP   = (L_WORK_CATEGORY == 2 & inlist(WORK_CATEGORY, 4, 5)) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte INFORMAL_TO_NONEMP  = (L_WORK_CATEGORY == 3 & inlist(WORK_CATEGORY, 4, 5)) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)

// Aggregate entry and exit indicators
gen byte JOB_ENTRY           = (inlist(L_WORK_CATEGORY, 4, 5) & inrange(WORK_CATEGORY, 1, 3)) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)
gen byte JOB_LOSS            = (inrange(L_WORK_CATEGORY, 1, 3) & inlist(WORK_CATEGORY, 4, 5)) if !missing(WORK_CATEGORY, L_WORK_CATEGORY)

label var WORK_UPWARD_MOB     "=1 if moved to higher-ranked WORK_CATEGORY (t vs t-1)"
label var WORK_DOWNWARD_MOB   "=1 if moved to lower-ranked WORK_CATEGORY (t vs t-1)"
label var WORK_SWITCH         "=1 if changed WORK_CATEGORY (t vs t-1)"
label var FORMAL_TO_INFORMAL  "=1 if transitioned from Formal (1) to Informal (3)"
label var INFORMAL_TO_FORMAL  "=1 if transitioned from Informal (3) to Formal (1)"
label var FORMAL_TO_SELFEMP   "=1 if transitioned from Formal (1) to Self-Employed (2)"
label var SELFEMP_TO_FORMAL   "=1 if transitioned from Self-Employed (2) to Formal (1)"
label var INFORMAL_TO_SELFEMP "=1 if transitioned from Informal (3) to Self-Employed (2)"
label var SELFEMP_TO_INFORMAL "=1 if transitioned from Self-Employed (2) to Informal (3)"
label var NONEMP_TO_FORMAL    "=1 if entered Formal (1) from Unemployed/OOWF (4-5)"
label var NONEMP_TO_SELFEMP   "=1 if entered Self-Employed (2) from Unemployed/OOWF (4-5)"
label var NONEMP_TO_INFORMAL  "=1 if entered Informal (3) from Unemployed/OOWF (4-5)"
label var FORMAL_TO_NONEMP    "=1 if exited Formal (1) to Unemployed/OOWF (4-5)"
label var SELFEMP_TO_NONEMP   "=1 if exited Self-Employed (2) to Unemployed/OOWF (4-5)"
label var INFORMAL_TO_NONEMP  "=1 if exited Informal (3) to Unemployed/OOWF (4-5)"
label var JOB_ENTRY           "=1 if entered employment (1-3) from Unemployed/OOWF (4-5)"
label var JOB_LOSS            "=1 if exited employment (1-3) to Unemployed/OOWF (4-5)"

// Occupational Skill Mobility (NCO_TIER: 1=High-Skill to 3=Elementary, among employed)
gen byte L_NCO_TIER = L.NCO_TIER
label values L_NCO_TIER nco_tier_lbl
label var L_NCO_TIER "1-wave lag: ranked NCO skill/task tier"

gen byte OCC_UPWARD_MOB   = (NCO_TIER < L_NCO_TIER)   if !missing(NCO_TIER, L_NCO_TIER)
gen byte OCC_DOWNWARD_MOB = (NCO_TIER > L_NCO_TIER)   if !missing(NCO_TIER, L_NCO_TIER)
gen byte NCO_DIV_SWITCH   = (NCO_DIV_1 != L.NCO_DIV_1) if !missing(NCO_DIV_1, L.NCO_DIV_1) & inrange(WORK_CATEGORY, 1, 3) & inrange(L_WORK_CATEGORY, 1, 3)

label var OCC_UPWARD_MOB   "=1 if climbed to higher-skill NCO_TIER (t vs t-1)"
label var OCC_DOWNWARD_MOB "=1 if fell to lower-skill NCO_TIER (t vs t-1)"
label var NCO_DIV_SWITCH   "=1 if changed 1-digit NCO division while employed (t vs t-1)"

// Industry Reallocation & Sector Mobility (NIC_TIER, NIC_2D_NUM, NIC_SALIENCE, among employed)
gen byte L_NIC_TIER = L.NIC_TIER
label values L_NIC_TIER nic_tier_lbl
label var L_NIC_TIER "1-wave lag: ranked 2-digit NIC institutional/skill tier"

gen byte NIC_UPWARD_MOB   = (NIC_TIER < L_NIC_TIER)          if !missing(NIC_TIER, L_NIC_TIER)
gen byte NIC_DOWNWARD_MOB = (NIC_TIER > L_NIC_TIER)          if !missing(NIC_TIER, L_NIC_TIER)
gen byte NIC_2D_SWITCH    = (NIC_2D_NUM != L.NIC_2D_NUM)     if !missing(NIC_2D_NUM, L.NIC_2D_NUM) & inrange(WORK_CATEGORY, 1, 3) & inrange(L_WORK_CATEGORY, 1, 3)
gen byte SALIENCE_SWITCH  = (NIC_SALIENCE != L.NIC_SALIENCE) if !missing(NIC_SALIENCE, L.NIC_SALIENCE)

label var NIC_UPWARD_MOB   "=1 if moved to higher-ranked NIC_TIER (t vs t-1)"
label var NIC_DOWNWARD_MOB "=1 if moved to lower-ranked NIC_TIER (t vs t-1)"
label var NIC_2D_SWITCH    "=1 if changed 2-digit NIC industry while employed (t vs t-1)"
label var SALIENCE_SWITCH  "=1 if changed NIC_SALIENCE orientation (t vs t-1)"

// Joint & Off-Diagonal Formality-Skill Mobility Indicators (continuously employed sample)
gen byte JOINT_UPWARD_MOB   = (WORK_UPWARD_MOB == 1 & OCC_UPWARD_MOB == 1)     if !missing(WORK_UPWARD_MOB, OCC_UPWARD_MOB)
gen byte WORK_ONLY_UP_MOB   = (WORK_UPWARD_MOB == 1 & OCC_UPWARD_MOB == 0)     if !missing(WORK_UPWARD_MOB, OCC_UPWARD_MOB)
gen byte OCC_ONLY_UP_MOB    = (WORK_UPWARD_MOB == 0 & OCC_UPWARD_MOB == 1)     if !missing(WORK_UPWARD_MOB, OCC_UPWARD_MOB)

gen byte JOINT_DOWNWARD_MOB = (WORK_DOWNWARD_MOB == 1 & OCC_DOWNWARD_MOB == 1) if !missing(WORK_DOWNWARD_MOB, OCC_DOWNWARD_MOB)
gen byte WORK_ONLY_DOWN_MOB = (WORK_DOWNWARD_MOB == 1 & OCC_DOWNWARD_MOB == 0) if !missing(WORK_DOWNWARD_MOB, OCC_DOWNWARD_MOB)
gen byte OCC_ONLY_DOWN_MOB  = (WORK_DOWNWARD_MOB == 0 & OCC_DOWNWARD_MOB == 1) if !missing(WORK_DOWNWARD_MOB, OCC_DOWNWARD_MOB)

label var JOINT_UPWARD_MOB   "=1 if both WORK_UPWARD_MOB=1 and OCC_UPWARD_MOB=1 (joint upgrading)"
label var WORK_ONLY_UP_MOB   "=1 if WORK_UPWARD_MOB=1 and OCC_UPWARD_MOB=0 (pure formalization)"
label var OCC_ONLY_UP_MOB    "=1 if WORK_UPWARD_MOB=0 and OCC_UPWARD_MOB=1 (pure skill upgrading)"
label var JOINT_DOWNWARD_MOB "=1 if both WORK_DOWNWARD_MOB=1 and OCC_DOWNWARD_MOB=1 (joint downgrading)"
label var WORK_ONLY_DOWN_MOB "=1 if WORK_DOWNWARD_MOB=1 and OCC_DOWNWARD_MOB=0 (contractual casualization)"
label var OCC_ONLY_DOWN_MOB  "=1 if WORK_DOWNWARD_MOB=0 and OCC_DOWNWARD_MOB=1 (task downgrading)"

// Verify wave-to-wave mobility frequencies
tab1 WORK_UPWARD_MOB WORK_DOWNWARD_MOB JOINT_UPWARD_MOB WORK_ONLY_UP_MOB OCC_ONLY_UP_MOB JOINT_DOWNWARD_MOB WORK_ONLY_DOWN_MOB OCC_ONLY_DOWN_MOB NIC_UPWARD_MOB NIC_DOWNWARD_MOB NIC_2D_SWITCH

**# PART 9: SAVING THE FINAL ANALYSIS DOCUMENT
xtset PANEL_ID WAVE_NO, delta(1)
sort HH_MEM_ID WAVE_NO
save "$PANEL/SIP_analysis.dta", replace

**# PART 10: SAVING THE .csv FOR R

keep PANEL_ID WAVE_NO GE15_MEM_WGT_FOR_COUNTRY_W ///
     WORK_CATEGORY L_WORK_CATEGORY NIC_2DIGIT ///
     WORK_UPWARD_MOB WORK_DOWNWARD_MOB ///
     OCC_UPWARD_MOB OCC_DOWNWARD_MOB ///
     WORK_ONLY_DOWN_MOB OCC_ONLY_DOWN_MOB JOINT_DOWNWARD_MOB ///
     NIC_2D_SWITCH JOB_LOSS ///
     INF_CPI WPI_INPUT IIP_INDUSTRY CREDIT_INDUSTRY ///
     q4_wtd_mean q4_sd q5_wtd_mean q3_wtd_mean ///
     L1_q4_wtd_mean L1_q4_sd
export delimited using "$PANEL/Fig_Data_Minimal.csv", nolabel replace