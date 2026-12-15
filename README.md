# Firm Inflation Expectations and Worker Mobility in India

**Examining Labour Market Shifts Amidst Changing Household and Business Inflation Expectations**

Srijayalakshmi Venkatesh, MS Economics 2025–27, Ahmedabad University
Summer Research Intern, Indian Institute of Management Ahmedabad (IIMA)
Under the guidance of Prof. Namrata Chindarkar, JSW School of Public Policy, IIMA

---

## 1. What this project does

This repository contains the data-construction code, estimation code, figure code and LaTeX sources for a study of whether firms' forward-looking cost and inflation expectations, and the dispersion of those expectations, are associated with the labour-market trajectories of Indian workers, over and above realised industry-level price, output and credit shocks.

It builds individual wave-to-wave transitions from a household panel and merges them, by wave and sector, with a firm expectations survey and industry-matched macroeconomic series.

> **Status:** research in progress. The code is complete and runs end to end, but no results are reported in this README. Treat all estimates as conditional associations, not causal effects (see [Limitations](#8-limitations-and-things-to-check)).

### Research question

How do forward-looking business inflation expectations, perceived cost pressures and expectation uncertainty, alongside realised industry-level price and output shocks, affect worker-level mobility across employment formality tiers, occupational skill tiers and industries in India?

### Outcome margins (all binary, constructed from consecutive waves, Δt = 1)

| Margin | Variables |
|---|---|
| Contract / formality | `WORK_UPWARD_MOB`, `WORK_DOWNWARD_MOB`, `WORK_ONLY_UP_MOB` (pure formalisation), `WORK_ONLY_DOWN_MOB` (pure casualisation) |
| Occupational skill | `OCC_UPWARD_MOB`, `OCC_DOWNWARD_MOB`, `OCC_ONLY_UP_MOB`, `OCC_ONLY_DOWN_MOB` |
| Joint | `JOINT_UPWARD_MOB`, `JOINT_DOWNWARD_MOB` |
| Extensive margin | `JOB_LOSS`, `JOB_ENTRY` |
| Industry | `NIC_2D_SWITCH` (2-digit NIC), plus `NIC_UPWARD_MOB`, `NIC_DOWNWARD_MOB`, `SALIENCE_SWITCH` |

---

## 2. Data

| Source | What it provides | Coverage | Access |
|---|---|---|---|
| **CMIE Consumer Pyramids Household Survey (CPHS)** | Individual employment arrangement, occupation (NCO), industry (NIC), income, demographics, survey weights | Waves 25–37 (Jan–Apr 2022 to Jan–Apr 2026), three four-month waves per year | Proprietary. **Not included** in this repository. |
| **Business Inflation Expectations Survey (BIES)**, Misra Centre for Financial Markets and Economy, IIMA | Monthly firm survey: profit margins (Q1), sales (Q2), current unit-cost change (Q3), 12-month-ahead unit-cost expectation as a binned distribution (Q4), 12-month-ahead CPI expectation (Q5) | Monthly from May 2017; aggregated here to CPHS waves | Monthly summary reports are public on the IIMA website. The micro-level file used here (`BIES.csv`) is **not included**. |
| **RBI Database on Indian Economy (DBIE)** | CPI (all, food, miscellaneous), IIP by use/activity, non-food bank credit by sector, WPI | Year-on-year series, matched to waves | Public. The assembled file `YoY_BIES_substitutes_full.csv` is **not included**. |

**Wave definition.** `WAVE_NO = 3 × (year − 2014) + ceil(month / 4)`, so Wave 25 = Jan–Apr 2022 and Wave 37 = Jan–Apr 2026. BIES months are averaged within each wave.

**Important:** BIES and CPHS are **not linked at the firm–worker level**. The match is by wave and broad sector, so BIES variables measure manufacturing firms' expectations in general, not those of a worker's own employer.

---

## 3. Repository structure

```
.
├── cleaning.do                 # Stata: builds the analysis panel and the minimal CSV for R
├── analysis.do                 # Stata: descriptives, Designs A–C, robustness, attrition test, tables
├── analysis.R                  # R: six publication figures from Fig_Data_Minimal.csv
├── main.tex                    # Research question, operationalisation, hypotheses H1–H4
├── research_paper_draft.tex    # Reference draft: Introduction, Literature Review, Conclusion
├── writing_sample_3.tex        # Earlier writing sample (industry-switch design)
├── references.bib              # Bibliography
├── READING_LIST.md             # Annotated list of papers still to read
└── README.md
```

Data files and generated outputs are expected in the folders below. They are not tracked.

```
Panels/   CPHS_panel.dta, BIES_substitutes.dta, BIES_wave_level.dta, SIP_analysis.dta, Fig_Data_Minimal.csv
Output/   Tables_TEX/, Tables_RTF/, Paper_Figures/
```

---

## 4. Pipeline

```
CPHS panel (.dta) ─┐
BIES.csv ──────────┼─> cleaning.do ─> SIP_analysis.dta ─> analysis.do ─> Tables (.tex, .rtf)
RBI DBIE .csv ─────┘        │
                            └─> Fig_Data_Minimal.csv ─> analysis.R ─> Figures (.png)
```

### 4.1 `cleaning.do`

| Part | Task |
|---|---|
| 1 | Clean the CPHS panel: drop emigrated/immigrated members, individuals who are always out of the workforce, and negative income entries |
| 2 | Prepare RBI macro series; build 1- and 2-wave lags at wave level |
| 3 | Process BIES: strip percent signs, compute wave-level weighted means and the uncertainty measure, lag once and twice |
| 4 | Merge CPHS, BIES and macro data; build **industry-matched** `IIP_INDUSTRY`, `CREDIT_INDUSTRY`, `WPI_INPUT` by NIC division |
| 5 | `WORK_CATEGORY`: 1 Formal salaried, 2 Self-employed, 3 Informal/casual, 4 Unemployed, 5 Out of workforce |
| 6 | `NCO_TIER`: 1 High-skill (NCO 1–3), 2 Middle-skill (NCO 4–8), 3 Elementary (NCO 9) |
| 7 | `NIC_TIER` (baseline formality and skill index by 2-digit NIC) and `NIC_SALIENCE` (consumer-facing vs upstream B2B) |
| 8 | Wave-to-wave mobility indicators from lags within `PANEL_ID` |
| 9–10 | Save `SIP_analysis.dta` and the minimal CSV for R |

**BIES construction (Part 3).**

- Binned responses are converted to expected values using interval midpoints: Q3/Q4 use −2, 0, 2, 4.5, 8, 12 per cent. The open-ended bottom and top bins are assigned −2 and 12 by assumption.
- Q4 variance = E[x²] − (E[x])², computed from the same midpoints. `q4_sd` is its square root and is the **expectation uncertainty** measure.
- Q1 and Q2 are net balances (share "more" minus share "less").
- Q5 is only asked in alternate months, so its wave average uses fewer months.

### 4.2 `analysis.do`

Requires `reghdfe`, `ftools`, `require` and `estout` (installed automatically from SSC if missing).

| Part | Content | Output |
|---|---|---|
| 1 | Predetermined controls: age, age², schooling, married, urban, lagged log income (asinh of real income), non-labour income share, lagged financial-inclusion indicators; lead of BIES Q4 for the placebo | — |
| 2 | Binary-variable audit and descriptive statistics | `Table_Binary_Unique_Entries`, `Table1A`, `Table1B` |
| 3 | **Design A:** all sectors, industry-matched realised shocks (lags 1–2), TWFE | `Table2_Main_Industry_Macro_TWFE` |
| 4 | **Design B:** manufacturing (NIC 10–33 at t−1), lagged BIES expectations, uncertainty, CPI expectation and net balances, plus realised manufacturing controls | `Table3_Manufacturing_BIES_Expectations` |
| 5 | **Design C:** continuous-treatment DiD. Lagged BIES measures interacted with prior contract category, State × Wave fixed effects | `Table4_Continuous_DiD_Vulnerability` |
| 6 | **Robustness (H4):** unweighted, full controls, forward vs backward (Q3 horse race), lead placebo, tenure ≥ 6 waves, manufacturing vs non-manufacturing. Plus next-wave attrition test | `Table5_Robustness_Checks` |

**Estimation details common to all designs:** linear probability model via `reghdfe`; survey-weighted (`GE15_MEM_WGT_FOR_COUNTRY_W`); individual fixed effects; two-way clustered standard errors (individual and lagged 2-digit NIC). Designs A and B additionally absorb state, wave-of-year (`SEASON_FE`) and NIC-specific linear trends; Design C replaces state and season effects with State × Wave.

### 4.3 `analysis.R`

Requires `data.table`, `ggplot2`, `scales`, `grid`.

| Figure | Content |
|---|---|
| Fig 1 | Realised macro series (RBI) and BIES expectations/uncertainty, 2022–2026 |
| Fig 2 | Labour-force composition across formality tiers by wave |
| Fig 3 | Wave-to-wave mobility and industry-switching rates |
| Fig 4 | BIES cost expectations and uncertainty vs manufacturing mobility (binned) |
| Fig 5 | Downward mobility by prior contract status in manufacturing (Design C) |
| Fig 6 | Manufacturing vs non-manufacturing placebo trends |

---

## 5. Hypotheses

Null in all cases: no expectation- or shock-driven reallocation (H₀: β = 0). All explanatory variables are lagged one or two waves so they pre-date the observed transition.

| | Design | Sample | Key regressors | Prediction |
|---|---|---|---|---|
| **H1** | A | All sectors | Lagged CPI and industry WPI input inflation, controlling for IIP and credit | More downward contract and skill mobility, job loss and switching; less upward formalisation |
| **H2** | B | Manufacturing (NIC 10–33) | Lagged BIES forward cost expectation, its dispersion, business CPI expectation | Same signs as H1, beyond realised manufacturing conditions |
| **H3** | C | Manufacturing | BIES × prior contract type, State × Wave FE | Larger effects for self-employed and informal/casual workers than for formal salaried workers |
| **H4** | Robustness | Manufacturing / all | Backward perceptions, future lead, sector interaction | Forward effect survives backward perceptions, lead ≈ 0, concentrated in manufacturing |

Full statements are in `main.tex`.

---

## 6. How to reproduce

1. Obtain the CPHS extract, `BIES.csv` and the assembled RBI series (see [Data](#2-data)).
2. Edit the path globals at the top of `cleaning.do` and `analysis.do`, and the paths at the top of `analysis.R`. They currently point to a local Windows directory.
   ```stata
   global CPHS  "…/CPHS/output"
   global PANEL "…/Panels"
   global SIP   "…/Output"
   ```
3. Run in order:
   ```
   do cleaning.do      // -> Panels/SIP_analysis.dta and Panels/Fig_Data_Minimal.csv
   do analysis.do      // -> Output/Tables_TEX, Output/Tables_RTF
   Rscript analysis.R  // -> Output/Paper_Figures
   ```
4. Compile the LaTeX files with `pdflatex` and `bibtex`. `main.tex` expects tables in `Tables/` and figures in `Pictures/` (see `\graphicspath`), and inputs `Tables/table5_robustness_checks`. Copy or rename the generated `.tex` tables accordingly.

**Software:** Stata 16 or later (with `reghdfe`, `ftools`, `require`, `estout`), R 4.x, a LaTeX distribution.

---

## 7. Variable dictionary (selected)

| Variable | Definition |
|---|---|
| `WORK_CATEGORY` | 1 Formal, 2 Self-employed, 3 Informal/casual, 4 Unemployed, 5 Out of workforce |
| `L_WORK_CATEGORY` | One-wave lag of `WORK_CATEGORY` |
| `WORK_DOWNWARD_MOB` | 1 if `WORK_CATEGORY` rose (worse) relative to the previous wave |
| `JOB_LOSS` | 1 if employed (1–3) at t−1 and unemployed or out of the workforce (4–5) at t |
| `WORK_ONLY_DOWN_MOB` | Contract downgrade with no occupational downgrade (pure casualisation) |
| `NIC_2D_SWITCH` | 1 if the 2-digit NIC industry changed between consecutive waves while employed |
| `L1_q4_wtd_mean` | BIES 12-month-ahead unit-cost expectation (%), wave average, lagged one wave |
| `L1_q4_sd` | BIES cost-expectation dispersion/uncertainty, lagged one wave |
| `L1_q5_wtd_mean` | BIES 12-month-ahead CPI expectation (%), lagged one wave |
| `L1_q3_wtd_mean` | BIES backward-looking unit-cost perception (%), lagged one wave |
| `F1_q4_wtd_mean` | One-wave **lead** of Q4, used only as a placebo |
| `WPI_INPUT`, `IIP_INDUSTRY`, `CREDIT_INDUSTRY` | RBI series matched to the worker's 2-digit NIC division |
| `L_IS_MANUF` | 1 if employed in NIC 10–33 at t−1 |

---

## 8. Limitations and things to check

These are properties of the current design and code that should be stated in the paper and, where possible, addressed.

1. **No firm–worker link.** Exposure to BIES is measured with error, which biases coefficients toward zero.
2. **Very few independent time points.** BIES variables vary only by wave. After lags, the expectation coefficients in Design B are identified from roughly a dozen wave-level observations, yet Design B includes about ten wave-level regressors plus seasonal effects and industry trends. Collinearity and overfitting are real risks. Clustering by individual and industry does not account for wave-level serial correlation. Consider wave-level inference, wild-cluster bootstrap, or a smaller specification.
3. **`q4_sd` mixes two things.** It is the standard deviation of the *pooled* binned distribution. If the bin shares are average individual probabilities (as IIMA describes), this combines average within-firm uncertainty and cross-firm disagreement. IIMA's published uncertainty measure is the square root of the *average individual variance*, which is not the same. Label the measure accordingly or construct both.
4. **Midpoint assumptions.** Open-ended bins are assigned −2% and 12% by assumption. Test sensitivity to these values.
5. **Outcome overlap.** Because Unemployed (4) and Out of workforce (5) rank below the employed categories, `WORK_DOWNWARD_MOB` includes exits from employment and overlaps with `JOB_LOSS`. The "pure" and "joint" variables are defined only for continuously employed workers. Moves between categories 4 and 5 also count as upward or downward.
6. **`JOB_LOSS` is not involuntary separation.** It includes retirement, study and household work.
7. **Ranking of self-employment.** Self-employment is ranked above informal work. Formal-to-self-employed moves are therefore coded as downward.
8. **Horizon mismatch.** BIES expectations are 12-month-ahead, but CPHS waves are four months apart.
9. **Real-income deflator** is a cumulative index built from year-on-year CPI inflation scaled by 4/12. It is an approximation.
10. **Attrition.** The next-wave attrition test is a first check, not a correction.
11. **Hard-coded paths** should be replaced with relative paths before publishing.

---

## 9. Data and code availability

Code in this repository is released for transparency and replication. CPHS data are licensed by CMIE and cannot be redistributed; BIES micro-data and the assembled macro file are not included. No individual-level data are stored here.

## 10. Citation

If you use this code, please cite:

> Venkatesh, S. (2026). *Examining Labour Market Shifts Amidst Changing Household and Business Inflation Expectations.* Working paper, Ahmedabad University / IIM Ahmedabad.

## 11. Acknowledgements

Prof. Namrata Chindarkar (JSW School of Public Policy, IIM Ahmedabad) for guidance, and the Misra Centre for Financial Markets and Economy, IIM Ahmedabad, for the Business Inflation Expectations Survey.

## 12. Contact

Srijayalakshmi Venkatesh, MS Economics, Ahmedabad University. Add email or LinkedIn here.
