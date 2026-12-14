<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>README — CPHS &amp; BIES Panel Construction and Cleaning Pipeline (SIP 2026)</title>
<style>
  :root {
    --bg: #f8fafc;
    --card: #ffffff;
    --text: #0f172a;
    --muted: #475569;
    --border: #e2e8f0;
    --accent: #1e3a8a;
    --accent-soft: #eff6ff;
    --code-bg: #f1f5f9;
  }
  * { box-sizing: border-box; }
  body {
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
    line-height: 1.65;
    color: var(--text);
    background: var(--bg);
    margin: 0;
    padding: 2rem 1rem;
  }
  .container {
    max-width: 1020px;
    margin: 0 auto;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 2.5rem;
    box-shadow: 0 4px 16px rgba(15, 23, 42, 0.04);
  }
  header {
    border-bottom: 2px solid var(--border);
    padding-bottom: 1.25rem;
    margin-bottom: 2rem;
  }
  h1 {
    font-size: 1.75rem;
    margin: 0 0 0.4rem 0;
    color: var(--accent);
  }
  .subtitle {
    color: var(--muted);
    font-size: 0.98rem;
    margin: 0;
  }
  h2 {
    font-size: 1.25rem;
    margin-top: 2rem;
    margin-bottom: 0.75rem;
    color: var(--accent);
    border-left: 4px solid var(--accent);
    padding-left: 0.65rem;
  }
  h3 {
    font-size: 1.05rem;
    margin-top: 1.25rem;
    margin-bottom: 0.4rem;
    color: #1e293b;
  }
  p { margin: 0.5rem 0 1rem 0; }
  ul, ol { margin: 0.5rem 0 1rem 1.4rem; padding: 0; }
  li { margin-bottom: 0.35rem; }
  code {
    font-family: "SFMono-Regular", Consolas, "Liberation Mono", Menlo, monospace;
    font-size: 0.88em;
    background: var(--code-bg);
    padding: 0.15rem 0.38rem;
    border-radius: 4px;
    color: #0f172a;
  }
  table {
    width: 100%;
    border-collapse: collapse;
    margin: 1rem 0 1.5rem 0;
    font-size: 0.92rem;
  }
  th, td {
    text-align: left;
    padding: 0.65rem 0.8rem;
    border: 1px solid var(--border);
    vertical-align: top;
  }
  th {
    background: var(--accent-soft);
    color: var(--accent);
    font-weight: 600;
  }
  tr:nth-child(even) td { background: #f8fafc; }
  .callout {
    background: var(--accent-soft);
    border-left: 4px solid var(--accent);
    padding: 0.9rem 1.1rem;
    border-radius: 0 6px 6px 0;
    margin: 1.25rem 0;
    font-size: 0.94rem;
  }
  .badge {
    display: inline-block;
    font-size: 0.76rem;
    font-weight: 600;
    padding: 0.12rem 0.5rem;
    border-radius: 999px;
    background: #dbeafe;
    color: #1e40af;
    margin-right: 0.35rem;
  }
  footer {
    margin-top: 2.5rem;
    padding-top: 1rem;
    border-top: 1px solid var(--border);
    font-size: 0.85rem;
    color: var(--muted);
  }
</style>
</head>
<body>
<div class="container">

<header>
  <h1>Data Cleaning &amp; Panel Construction Pipeline (Parts 1–9)</h1>
  <p class="subtitle">Documentation for merging CMIE CPHS individual panel data, macro substitutes, and RBI Business Inflation Expectations Survey (BIES) waves into <code>SIP_analysis.dta</code>.</p>
</header>

<h2>1. Overview &amp; Directory Architecture</h2>
<p>This Stata pipeline ingests three raw/intermediate datasets, harmonizes survey classifications across waves, constructs multi-dimensional worker formality, occupational skill, and industry tiers, computes consecutive wave-to-wave (<code>t</code> vs. <code>t-1</code>) mobility indicators, and exports a clean, panel-ready dataset for separate econometric analysis.</p>

<table>
  <thead>
    <tr>
      <th>Global Macro</th>
      <th>Configured Path</th>
      <th>Role in Pipeline</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>$CPHS</code></td>
      <td><code>C:/SRIJAYALAKSHMI/WORK/CPHS/output</code></td>
      <td>Source directory for accepted CPHS individual panel responses.</td>
    </tr>
    <tr>
      <td><code>$PANEL</code></td>
      <td><code>C:/SRIJAYALAKSHMI/WORK/SIP 2026/Panels</code></td>
      <td>Input directory for macro/BIES CSVs and output directory for intermediate &amp; final <code>.dta</code> panels.</td>
    </tr>
    <tr>
      <td><code>$SIP</code></td>
      <td><code>C:/SRIJAYALAKSHMI/WORK/SIP 2026/Output</code></td>
      <td>Target folder reserved for downstream econometric tables and analysis exports.</td>
    </tr>
  </tbody>
</table>

<h2>2. Input &amp; Output Datasets</h2>
<table>
  <thead>
    <tr>
      <th>Stage</th>
      <th>Filename</th>
      <th>Unit of Observation</th>
      <th>Description</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><span class="badge">Input</span>Part 1</td>
      <td><code>$CPHS/cphs_employment_income_accepted_responses_panel_clean.dta</code></td>
      <td>Individual &times; Wave (<code>HH_MEM_ID</code>, <code>WAVE_NO</code>)</td>
      <td>Raw accepted CPHS panel responses containing demographics, employment, NCO/NIC codes, income sources, and weights.</td>
    </tr>
    <tr>
      <td><span class="badge">Input</span>Part 2</td>
      <td><code>$PANEL/YoY_BIES_substitutes_full.csv</code></td>
      <td>Wave (<code>WAVE_NO</code>)</td>
      <td>Wave-level year-on-year macroeconomic series (CPI, sector-level IIP, non-food bank credit, and WPI).</td>
    </tr>
    <tr>
      <td><span class="badge">Input</span>Part 3</td>
      <td><code>$PANEL/BIES.csv</code></td>
      <td>Survey Month</td>
      <td>RBI Business Inflation Expectations Survey (BIES) response distributions (Q1–Q5) for manufacturing firms.</td>
    </tr>
    <tr>
      <td><span class="badge">Temp</span>Part 1</td>
      <td><code>$PANEL/CPHS_panel.dta</code></td>
      <td>Individual &times; Wave</td>
      <td>Cleaned CPHS micro-panel excluding migrants, always-OOWF members, and negative income records.</td>
    </tr>
    <tr>
      <td><span class="badge">Temp</span>Part 2</td>
      <td><code>$PANEL/BIES_substitutes.dta</code></td>
      <td>Wave (<code>WAVE_NO</code>)</td>
      <td>Wave-level macro indicators with 1-wave (<code>L_</code>) and 2-wave (<code>L2_</code>) lags.</td>
    </tr>
    <tr>
      <td><span class="badge">Temp</span>Part 3</td>
      <td><code>$PANEL/BIES_wave_level.dta</code></td>
      <td>Wave (<code>WAVE_NO</code>)</td>
      <td>Monthly BIES weighted means, net balances, uncertainty (SD), and 1-/2-wave lags collapsed to CPHS waves.</td>
    </tr>
    <tr>
      <td><span class="badge">Final</span>Part 9</td>
      <td><code>$PANEL/SIP_analysis.dta</code></td>
      <td>Individual &times; Wave (<code>PANEL_ID</code>, <code>WAVE_NO</code>)</td>
      <td>Final merged analysis dataset declared with <code>xtset PANEL_ID WAVE_NO, delta(1)</code> and full mobility suite.</td>
    </tr>
  </tbody>
</table>

<h2>3. Step-by-Step Pipeline Execution</h2>

<h3>Part 1: CPHS Micro-Panel Cleaning</h3>
<ul>
  <li><strong>Migration Filtering:</strong> Decodes <code>MEM_STATUS</code> (if labeled numeric) and drops individuals recorded as <code>"Emigrated"</code> or <code>"Immigrated"</code>.</li>
  <li><strong>Employment Arrangement Harmonization:</strong> Drops inconsistent rows where <code>EMPLOYMENT_ARRANGEMENT == "NA"</code> while <code>EMPLOYMENT_STATUS == "Employed"</code>; recodes remaining <code>"NA"</code> entries to <code>"OOWF"</code> (Out of Workforce).</li>
  <li><strong>Always-OOWF Exclusion:</strong> Identifies individuals whose status is <code>"OOWF"</code> across every observed wave (<code>_ALWAYS_OOWF == 1</code>) and removes them so the sample retains labor-market participants and transitioners.</li>
  <li><strong>Income Validation:</strong> Drops observations with strictly negative values across all 15 individual income variables (<code>INC_FRM_*</code>) while preserving valid zeros and missing values.</li>
</ul>

<h3>Part 2: Macroeconomic Substitutes Preparation</h3>
<ul>
  <li>Imports <code>YoY_BIES_substitutes_full.csv</code> and standardizes CPI (<code>INF_CPI</code>, <code>INF_FOOD</code>, <code>INF_CORE</code>), sectoral IIP (<code>IIP_MANUF</code>, <code>IIP_MINING</code>, <code>IIP_ELEC</code>, <code>IIP_IIP</code>), non-food bank credit (<code>CREDIT_IND</code>, <code>CREDIT_SVC</code>, <code>CREDIT_AGR</code>, <code>CREDIT_NF_TOTAL</code>), and WPI (<code>WPI_MANUF</code>, <code>WPI_PRIMARY</code>, <code>WPI_SPLICED_ALL_COMMODITIES</code>).</li>
  <li>Declares <code>tsset WAVE_NO</code> and generates 1-wave (<code>L_</code>) and 2-wave (<code>L2_</code>) lags prior to merging onto worker records.</li>
</ul>

<h3>Part 3: RBI BIES Survey Aggregation &amp; Indices</h3>
<ul>
  <li>Strips percentage strings, rescales response shares to decimals, parses survey dates (<code>%tm</code>), and maps survey months onto 4-month CPHS waves via <code>WAVE_NO = 3 * (bies_year - 2014) + ceil(bies_month / 4)</code>.</li>
  <li><strong>Weighted Expectation Indices:</strong> Uses bin midpoints (<code>-2, 0, 2, 4.5, 8, 12</code> for Q3/Q4; <code>-1.5</code> to <code>9</code> for Q5) to compute backward cost perception (<code>q3_wtd_mean</code>), 12-month forward cost expectation (<code>q4_wtd_mean</code>), and CPI inflation expectation (<code>q5_wtd_mean</code>).</li>
  <li><strong>Net Balances &amp; Uncertainty:</strong> Computes profit margin net balance (<code>q1_net_balance</code>), sales net balance (<code>q2_net_balance</code>), and forward cost expectation dispersion (<code>q4_variance</code>, <code>q4_sd</code>). Collapses monthly values to wave means and generates 1-wave (<code>L1_</code>) and 2-wave (<code>L2_</code>) lags.</li>
</ul>

<h3>Part 4: Merge, Industry-Matched Macro &amp; Panel Declaration</h3>
<ul>
  <li>Merges macro substitutes and wave-level BIES series onto <code>CPHS_panel.dta</code> via <code>m:1 WAVE_NO</code>.</li>
  <li>Extracts numeric 2-digit NIC codes to assign industry-specific growth and cost pressures (<code>IIP_INDUSTRY</code>, <code>CREDIT_INDUSTRY</code>, <code>WPI_INPUT</code>, and their 1- and 2-wave lags) with economy-wide fallbacks.</li>
  <li>Generates numeric <code>PANEL_ID = group(HH_MEM_ID)</code> and declares <code>xtset PANEL_ID WAVE_NO, delta(1)</code>.</li>
</ul>

<h3>Parts 5–7: Structural Rankings (Work Formality, Occupation Skill &amp; Industry)</h3>
<table>
  <thead>
    <tr>
      <th>Variable</th>
      <th>Scale &amp; Labels</th>
      <th>Construction Logic</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>WORK_CATEGORY</code><br><em>(Part 5)</em></td>
      <td><code>1</code> = Formal<br><code>2</code> = Self-Employed<br><code>3</code> = Informal<br><code>4</code> = Unemployed<br><code>5</code> = OOWF</td>
      <td>Harmonizes legacy and updated CPHS <code>EMPLOYMENT_ARRANGEMENT</code> strings (including digital platform labels) and separates <code>OOWF</code> (using <code>NATURE_OF_OCCUPATION</code>) from active <code>Unemployed</code>.</td>
    </tr>
    <tr>
      <td><code>NCO_TIER</code><br><em>(Part 6)</em></td>
      <td><code>1</code> = High-Skill (NCO 1–3)<br><code>2</code> = Middle-Skill (NCO 4–8)<br><code>3</code> = Elementary (NCO 9)</td>
      <td>Extracts 1-digit NCO major division (<code>NCO_DIV_1</code>) from <code>NCO_4DIGIT</code> and groups into three task/skill tiers restricted to employed workers (<code>WORK_CATEGORY</code> 1–3).</td>
    </tr>
    <tr>
      <td><code>NIC_TIER</code><br><em>(Part 7)</em></td>
      <td><code>1</code> = High Institutional/Skill NIC<br><code>2</code> = Medium/Mixed NIC<br><code>3</code> = Low/Informal-Dominated NIC</td>
      <td>Computes weighted baseline-wave shares of formal employment and high-skill occupations by 2-digit NIC (<code>NIC_2D_NUM</code>), standardizes into <code>NIC_INST_INDEX</code>, and splits into time-invariant terciles.</td>
    </tr>
    <tr>
      <td><code>NIC_SALIENCE</code><br><em>(Part 7)</em></td>
      <td><code>1</code> = Consumer-Facing (Household Salience)<br><code>2</code> = Mixed / Commercial Services<br><code>3</code> = Upstream / B2B (Firm Salience)</td>
      <td>Classifies 2-digit NIC divisions by downstream consumer orientation (e.g., food/retail/hospitality) versus upstream/intermediate B2B production (mining, heavy manufacturing, utilities, construction).</td>
    </tr>
  </tbody>
</table>

<h3>Part 8: Wave-to-Wave Mobility Suite</h3>
<div class="callout">
  <strong>Consecutive-Wave Guarantee:</strong> Because <code>xtset PANEL_ID WAVE_NO, delta(1)</code> is active, all lag operators (<code>L.</code>) compare strictly consecutive waves (<code>t</code> vs. <code>t-1</code>) for the same individual. If a person skips a wave, mobility indicators automatically evaluate to missing (<code>.</code>) rather than treating multi-wave gaps as single-period transitions.
</div>
<ul>
  <li><strong>8A. Employment &amp; Labor Force Transitions:</strong>
    <ul>
      <li>Directional &amp; switch indicators: <code>WORK_UPWARD_MOB</code> (<code>WORK_CATEGORY &lt; L.WORK_CATEGORY</code>), <code>WORK_DOWNWARD_MOB</code>, <code>WORK_SWITCH</code>.</li>
      <li>All 6 pairwise employed transitions: <code>FORMAL_TO_INFORMAL</code>, <code>INFORMAL_TO_FORMAL</code>, <code>FORMAL_TO_SELFEMP</code>, <code>SELFEMP_TO_FORMAL</code>, <code>INFORMAL_TO_SELFEMP</code>, <code>SELFEMP_TO_INFORMAL</code>.</li>
      <li>All 6 non-employment entries/exits &amp; totals: <code>NONEMP_TO_FORMAL</code>, <code>NONEMP_TO_SELFEMP</code>, <code>NONEMP_TO_INFORMAL</code>, <code>FORMAL_TO_NONEMP</code>, <code>SELFEMP_TO_NONEMP</code>, <code>INFORMAL_TO_NONEMP</code>, <code>JOB_ENTRY</code>, <code>JOB_LOSS</code>.</li>
    </ul>
  </li>
  <li><strong>8B. Occupational Mobility:</strong> <code>OCC_UPWARD_MOB</code>, <code>OCC_DOWNWARD_MOB</code> (across <code>NCO_TIER</code>), and <code>NCO_DIV_SWITCH</code> (1-digit NCO switch while continuously employed).</li>
  <li><strong>8C. Industry Mobility:</strong> <code>NIC_UPWARD_MOB</code>, <code>NIC_DOWNWARD_MOB</code> (across <code>NIC_TIER</code>), <code>NIC_2D_SWITCH</code> (2-digit NIC change while employed), and <code>SALIENCE_SWITCH</code>.</li>
  <li><strong>8D. Joint &amp; Off-Diagonal Formality-Skill Mobility (Continuously Employed):</strong>
    <ul>
      <li>Upward channels: <code>JOINT_UPWARD_MOB</code> (both contract &amp; skill up), <code>WORK_ONLY_UP_MOB</code> (pure formalization), <code>OCC_ONLY_UP_MOB</code> (pure skill upgrading).</li>
      <li>Downward channels: <code>JOINT_DOWNWARD_MOB</code> (both contract &amp; skill down), <code>WORK_ONLY_DOWN_MOB</code> (contractual casualization), <code>OCC_ONLY_DOWN_MOB</code> (task downgrading).</li>
    </ul>
  </li>
</ul>

<h3>Part 9: Final Output Export</h3>
<p>Re-verifies <code>xtset PANEL_ID WAVE_NO, delta(1)</code>, sorts by <code>HH_MEM_ID WAVE_NO</code>, and writes <code>$PANEL/SIP_analysis.dta</code> for downstream econometric scripts.</p>

<h2>4. Important Notes for Downstream Analysis (Separate <code>.do</code> File)</h2>
<ul>
  <li><strong>BIES Sector Scope:</strong> RBI's BIES covers <strong>manufacturing firms only</strong>. Restrict BIES expectation regressions to workers employed in manufacturing at <code>t-1</code> (<code>inrange(L.NIC_2D_NUM, 10, 33)</code>) or interact BIES series with predetermined sector exposure.</li>
  <li><strong>Wave Fixed Effects vs. Wave-Level Regressors:</strong> Pure wave-level BIES variables (<code>L1_q4_wtd_mean</code>, <code>L1_q4_sd</code>, etc.) are collinear with <code>WAVE_NO</code> fixed effects; identify them either using wave-of-year seasonal fixed effects (<code>mod(WAVE_NO, 3)</code>) plus industry trends, or via exposure interactions inside <code>STATE#WAVE_NO</code> fixed effects.</li>
  <li><strong>Predetermined Controls:</strong> Lag individual and household income controls (<code>INC_FRM_ALL_SRCS</code>, <code>TOT_INC</code>) to <code>t-1</code> so contemporaneous wave-<code>t</code> income does not act as a post-treatment control for wave-<code>t</code> job transitions.</li>
</ul>

<footer>
  Generated for SIP 2026 CPHS–BIES Panel Pipeline &bull; Output file: <code>$PANEL/SIP_analysis.dta</code>
</footer>

</div>
</body>
</html>
