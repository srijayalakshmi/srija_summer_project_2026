library(data.table)
library(ggplot2)
library(scales)
library(grid)

# 1. Paths & Output Directory
csv_path <- "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Panels/Fig_Data_Minimal.csv"
out_dir  <- "C:/SRIJAYALAKSHMI/WORK/SIP 2026/Output/Paper_Figures"
if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)

# 2. Load Minimal CSV & Standardize Variables
df <- fread(csv_path)
setorder(df, PANEL_ID, WAVE_NO)

# Standardize WORK_CATEGORY and L_WORK_CATEGORY (handles numeric 1-5 or text labels)
std_work_cat <- function(x) {
  s <- trimws(as.character(x))
  fifelse(s %in% c("1", "Formal", "Formal Salaried", "Regular Salaried"), "1",
          fifelse(s %in% c("2", "Self-Employed", "Self Employed"), "2",
                  fifelse(s %in% c("3", "Informal", "Informal / Casual", "Casual", "Casual Wage"), "3",
                          fifelse(s %in% c("4", "Unemployed"), "4",
                                  fifelse(s %in% c("5", "Out of Workforce", "Out of Workforce (OOWF)", "OOWF", "Not in Labour Force"), "5",
                                          NA_character_)))))
}

df[, work_cat_now := std_work_cat(WORK_CATEGORY)]
df[, work_cat_lag := std_work_cat(L_WORK_CATEGORY)]

# Construct predetermined Manufacturing indicator (NIC 10-33 at t-1)
df[, nic_str      := tolower(trimws(as.character(NIC_2DIGIT)))]
df[, nic_num      := suppressWarnings(as.integer(substr(nic_str, 1, 2)))]
df[, is_manuf_now := fifelse(!is.na(nic_num) & nic_num >= 10L & nic_num <= 33L, 1L,
                             fifelse(grepl("manuf", nic_str), 1L,
                                     fifelse(!is.na(nic_str) & nic_str != "" & nic_str != "na", 0L, NA_integer_)))]

df[, L_IS_MANUF := shift(is_manuf_now, 1L, type = "lag"), by = PANEL_ID]
df[WAVE_NO - shift(WAVE_NO, 1L, type = "lag") != 1L, L_IS_MANUF := NA_integer_]

# Effective weight normalised within wave (mean=1 per wave so fallback=1 waves are weighted equally)
df[, wgt_eff := fifelse(!is.na(GE15_MEM_WGT_FOR_COUNTRY_W) & GE15_MEM_WGT_FOR_COUNTRY_W > 0,
                        as.numeric(GE15_MEM_WGT_FOR_COUNTRY_W), 1.0)]
df[, wgt_norm := wgt_eff / mean(wgt_eff, na.rm = TRUE), by = WAVE_NO]

# Helper: Survey-weighted mean (never drops waves when weight column is NA)
w_mean <- function(x, w) {
  ok <- !is.na(x) & !is.na(w) & w > 0
  if (!any(ok)) return(NA_real_)
  sum(x[ok] * w[ok]) / sum(w[ok])
}

# Helper: Save single ggplot as 300-DPI PNG only
save_single <- function(plot_obj, filename_base, w = 10.5, h = 6) {
  ggsave(file.path(out_dir, paste0(filename_base, ".png")),
         plot_obj, width = w, height = h, dpi = 300, bg = "white")
}

# Helper: Stack two ggplots vertically using base R grid (PNG only)
save_stacked <- function(p_top, p_bot, main_title, sub_title, cap_text,
                         filename_base, w = 10.5, h = 8.5) {
  png(file.path(out_dir, paste0(filename_base, ".png")),
      width = w, height = h, units = "in", res = 300, bg = "white")
  grid.newpage()
  pushViewport(viewport(layout = grid.layout(
    nrow = 4, ncol = 1,
    heights = unit(c(0.95, 4.2, 4.4, 0.45), "null")
  )))
  grid.text(main_title, x = 0.03, y = 0.68, just = "left",
            gp = gpar(fontface = "bold", fontsize = 13.5, col = "#1B263B"),
            vp = viewport(layout.pos.row = 1, layout.pos.col = 1))
  grid.text(sub_title, x = 0.03, y = 0.25, just = "left",
            gp = gpar(fontsize = 10, col = "grey30"),
            vp = viewport(layout.pos.row = 1, layout.pos.col = 1))
  print(p_top, vp = viewport(layout.pos.row = 2, layout.pos.col = 1))
  print(p_bot, vp = viewport(layout.pos.row = 3, layout.pos.col = 1))
  grid.text(cap_text, x = 0.03, y = 0.5, just = "left",
            gp = gpar(fontsize = 8.5, col = "grey45"),
            vp = viewport(layout.pos.row = 4, layout.pos.col = 1))
  dev.off()
}

# 3. Shared Wave Axis & Publication Theme
wave_axis <- scale_x_continuous(
  breaks = seq(25, 37, by = 2),
  labels = function(x) {
    yr  <- 2022 + (x - 25) %/% 3
    per <- ((x - 25) %% 3) + 1
    lbls <- c("Jan–Apr", "May–Aug", "Sep–Dec")
    paste0(lbls[per], " ", yr)
  },
  expand = expansion(mult = c(0.03, 0.04))
)

theme_paper <- theme_minimal(base_size = 11.5) +
  theme(
    plot.title       = element_text(face = "bold", size = 12.5, colour = "#1B263B", margin = margin(b = 4)),
    plot.subtitle    = element_text(size = 10, colour = "grey30", margin = margin(b = 10)),
    plot.caption     = element_text(size = 8.5, colour = "grey45", hjust = 0, margin = margin(t = 8)),
    plot.margin      = margin(t = 12, r = 16, b = 12, l = 18),
    strip.text       = element_text(face = "bold", size = 10.5, colour = "#1B263B"),
    strip.background = element_rect(fill = "#F4F6F9", colour = NA),
    axis.text.x      = element_text(size = 8.5, angle = 35, hjust = 1),
    axis.title       = element_text(size = 10, face = "bold", colour = "#2B2D42"),
    legend.position  = "bottom",
    legend.title     = element_blank(),
    legend.text      = element_text(size = 9.5),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(colour = "grey90", linewidth = 0.4)
  )


# FIGURE 1: MACROECONOMIC SHOCKS (CMIE Economic Outlook) & BUSINESS EXPECTATIONS (IIMA BIES)

macro_wave <- df[, .(
  `CPI Inflation (YoY %)`            = mean(INF_CPI, na.rm = TRUE),
  `Industry WPI Input Inflation (%)` = w_mean(WPI_INPUT, wgt_norm),
  `Industry IIP Growth (YoY %)`      = w_mean(IIP_INDUSTRY, wgt_norm),
  `Industry Bank Credit Growth (%)`  = w_mean(CREDIT_INDUSTRY, wgt_norm)
), by = WAVE_NO][order(WAVE_NO)]

macro_long <- melt(macro_wave, id.vars = "WAVE_NO", variable.name = "Series", value.name = "Rate")
macro_long <- macro_long[!is.na(Rate)]

p1a <- ggplot(macro_long, aes(x = WAVE_NO, y = Rate, colour = Series, linetype = Series)) +
  geom_hline(yintercept = 0, colour = "grey65", linewidth = 0.4) +
  geom_line(linewidth = 1.05) +
  geom_point(size = 2) +
  wave_axis +
  scale_colour_manual(values = c("#D62828", "#F77F00", "#2A9D8F", "#264653")) +
  scale_linetype_manual(values = c("solid", "solid", "dashed", "dotdash")) +
  labs(title = "Panel A: Realised Prices, Output, and Credit Growth (CMIE Economic Outlook)",
       x = NULL, y = "YoY Growth / Inflation (%)") +
  theme_paper + guides(colour = guide_legend(nrow = 2))

bies_wave <- df[, .(
  `12m Forward Unit Cost Expectation (Q4 Mean, %)` = mean(q4_wtd_mean, na.rm = TRUE),
  `12m Business CPI Expectation (Q5 Mean, %)`      = mean(q5_wtd_mean, na.rm = TRUE),
  `Backward Unit Cost Perception (Q3 Mean, %)`     = mean(q3_wtd_mean, na.rm = TRUE),
  `Cost Expectation Dispersion (Q4 SD)`            = mean(q4_sd, na.rm = TRUE)
), by = WAVE_NO][order(WAVE_NO)]

bies_long <- melt(bies_wave, id.vars = "WAVE_NO", variable.name = "Series", value.name = "Value")
bies_long <- bies_long[!is.na(Value)]

p1b <- ggplot(bies_long, aes(x = WAVE_NO, y = Value, colour = Series, linetype = Series)) +
  geom_line(linewidth = 1.05) +
  geom_point(size = 2) +
  wave_axis +
  scale_colour_manual(values = c("#1D3557", "#E63946", "#8D99AE", "#457B9D")) +
  scale_linetype_manual(values = c("solid", "dashed", "dotted", "twodash")) +
  labs(title = "Panel B: Manufacturing Inflation Expectations & Dispersion (IIMA BIES)",
       x = "CPHS Survey Wave", y = "Expected Change / Dispersion (%)") +
  theme_paper + guides(colour = guide_legend(nrow = 2))

save_stacked(
  p1a, p1b,
  main_title = "Figure 1: Macroeconomic Environment and Firm Inflation Expectations (2022–2026)",
  sub_title  = "Wave-level realised macro series (CMIE Economic Outlook) alongside IIMA Misra Centre BIES forward cost expectations and dispersion",
  cap_text   = "Sources: CMIE-CPHS (Waves 25–37), CMIE Economic Outlook, and IIMA Misra Centre Business Inflation Expectations Survey (BIES).",
  filename_base = "Fig1_Macro_And_BIES_Expectations"
)


# FIGURE 2: WORKFORCE FORMALITY & LABOUR MARKET STRUCTURE ACROSS WAVES

cat_labels <- c(
  "1" = "Formal Salaried",
  "2" = "Self-Employed",
  "3" = "Informal / Casual",
  "4" = "Unemployed",
  "5" = "Out of Workforce (OOWF)"
)

comp_df <- df[!is.na(work_cat_now),
              .(wgt_pop = sum(wgt_norm, na.rm = TRUE)),
              by = .(WAVE_NO, work_cat_now)]
comp_df[, share_pct := 100 * wgt_pop / sum(wgt_pop), by = WAVE_NO]
comp_df[, Category := factor(cat_labels[work_cat_now], levels = cat_labels)]

fig2 <- ggplot(comp_df, aes(x = WAVE_NO, y = share_pct, fill = Category)) +
  geom_area(alpha = 0.88, colour = "white", linewidth = 0.3) +
  wave_axis +
  scale_y_continuous(labels = function(x) paste0(x, "%"), expand = c(0, 0)) +
  scale_fill_manual(values = c("#1D3557", "#457B9D", "#E9C46A", "#E76F51", "#CED4DA")) +
  labs(
    title    = "Figure 2: Labour Force Composition Across Formality Tiers (Waves 25–37)",
    subtitle = "Share of working-age adults (15+) across ranked employment arrangements (within-wave normalised weights)",
    x        = "CPHS Survey Wave",
    y        = "Share of Adult Sample (%)",
    caption  = "Source: CMIE-CPHS (Waves 25–37)."
  ) +
  theme_paper + guides(fill = guide_legend(nrow = 2))

save_single(fig2, "Fig2_Baseline_Labour_Composition", w = 10, h = 5.8)


# FIGURE 3: WAVE-TO-WAVE WORKER MOBILITY RATES ACROSS FOUR MARGINS

mob_wave <- df[!is.na(work_cat_lag), .(
  `Contractual Upward (Formalisation)`   = 100 * w_mean(WORK_UPWARD_MOB, wgt_norm),
  `Contractual Downward (Casualisation)` = 100 * w_mean(WORK_DOWNWARD_MOB, wgt_norm),
  `Occupational Skill Upgrading`         = 100 * w_mean(OCC_UPWARD_MOB, wgt_norm),
  `Occupational Skill Downgrading`       = 100 * w_mean(OCC_DOWNWARD_MOB, wgt_norm),
  `2-Digit NIC Industry Switch`          = 100 * w_mean(NIC_2D_SWITCH, wgt_norm),
  `Employment Exit (Job Loss)`           = 100 * w_mean(JOB_LOSS, wgt_norm)
), by = WAVE_NO][order(WAVE_NO)]

mob_long <- melt(mob_wave, id.vars = "WAVE_NO", variable.name = "Indicator", value.name = "Pct")
mob_long <- mob_long[!is.na(Pct)]
mob_long[, Panel := fifelse(grepl("Contractual", Indicator), "A. Contractual Formality Mobility",
                            fifelse(grepl("Occupational", Indicator), "B. Occupational Skill Mobility (NCO)",
                                    "C. Industry Switching & Job Loss"))]

fig3 <- ggplot(mob_long, aes(x = WAVE_NO, y = Pct, colour = Indicator, linetype = Indicator)) +
  geom_line(linewidth = 1.05) +
  geom_point(size = 1.9) +
  facet_wrap(~ Panel, scales = "free_y", ncol = 1) +
  wave_axis +
  scale_colour_manual(values = c("#2A9D8F", "#D62828", "#457B9D", "#E76F51", "#6D597A", "#1D3557")) +
  scale_linetype_manual(values = c("solid", "dashed", "solid", "dashed", "solid", "dotdash")) +
  labs(
    title    = "Figure 3: Wave-to-Wave Labour Mobility and Industry Switching Rates",
    subtitle = "Transition probabilities (%) between consecutive waves (t-1 to t); upward and downward churn move together",
    x        = "CPHS Survey Wave",
    y        = "Transition Rate (%)",
    caption  = "Source: CMIE-CPHS consecutive person-wave panel (Waves 26–37, within-wave normalised weights)."
  ) +
  theme_paper + guides(colour = guide_legend(nrow = 2))

save_single(fig3, "Fig3_Mobility_Rates_Over_Time", w = 10.5, h = 8.5)


# FIGURE 4: IIMA BIES FORWARD COST EXPECTATIONS & DISPERSION VS. MANUFACTURING MOBILITY

manuf_wave <- df[L_IS_MANUF == 1 & !is.na(L1_q4_wtd_mean), .(
  L1_q4_wtd_mean = first(L1_q4_wtd_mean),
  L1_q4_sd       = first(L1_q4_sd),
  `Downward Contract Mobility (%)` = 100 * w_mean(WORK_DOWNWARD_MOB, wgt_norm),
  `2-Digit NIC Switch Rate (%)`    = 100 * w_mean(NIC_2D_SWITCH, wgt_norm)
), by = WAVE_NO]

manuf_long <- melt(manuf_wave,
                   id.vars = c("WAVE_NO", "L1_q4_wtd_mean", "L1_q4_sd"),
                   variable.name = "Outcome", value.name = "Rate")
manuf_long <- manuf_long[!is.na(Rate)]

p4a <- ggplot(manuf_long, aes(x = L1_q4_wtd_mean, y = Rate, colour = Outcome)) +
  geom_point(size = 3, alpha = 0.85) +
  geom_text(aes(label = paste0("W", WAVE_NO)), vjust = -0.8, size = 2.6, show.legend = FALSE) +
  geom_smooth(method = "lm", se = TRUE, alpha = 0.18, linewidth = 1) +
  facet_wrap(~ Outcome, scales = "free_y") +
  scale_colour_manual(values = c("#D62828", "#1D3557")) +
  labs(title = "Panel A: Lagged 12m Forward Unit Cost Expectation (L1 Q4 Mean, %)",
       x = "L1 IIMA BIES Forward Unit Cost Expectation (%)",
       y = "Wave-to-Wave Mobility Rate (%)") +
  theme_paper + theme(legend.position = "none", axis.text.x = element_text(angle = 0, hjust = 0.5))

p4b <- ggplot(manuf_long, aes(x = L1_q4_sd, y = Rate, colour = Outcome)) +
  geom_point(size = 3, alpha = 0.85) +
  geom_text(aes(label = paste0("W", WAVE_NO)), vjust = -0.8, size = 2.6, show.legend = FALSE) +
  geom_smooth(method = "lm", se = TRUE, alpha = 0.18, linewidth = 1) +
  facet_wrap(~ Outcome, scales = "free_y") +
  scale_colour_manual(values = c("#E76F51", "#457B9D")) +
  labs(title = "Panel B: Lagged Cost Expectation Dispersion (L1 Q4 SD)",
       x = "L1 IIMA BIES Cost Expectation Dispersion (SD)",
       y = "Wave-to-Wave Mobility Rate (%)") +
  theme_paper + theme(legend.position = "none", axis.text.x = element_text(angle = 0, hjust = 0.5))

save_stacked(
  p4a, p4b,
  main_title = "Figure 4: IIMA BIES Cost Expectations, Dispersion, and Manufacturing Mobility",
  sub_title  = "Weakly positive and imprecise wave-level associations (n = 12 waves); note single high-leverage early wave",
  cap_text   = "Sources: CMIE-CPHS manufacturing sub-sample (NIC 10–33 at t-1) and IIMA Misra Centre BIES. Shaded bands show 95% CIs.",
  filename_base = "Fig4_BIES_vs_Manuf_Mobility_Binned",
  w = 10, h = 7.8
)


# FIGURE 5: DOWNWARD MOBILITY BY PRIOR CONTRACT STATUS & EXPECTATION REGIME

# Two-line wrapped labels + centered horizontal text prevent left-margin clipping
vuln_labels <- c(
  "1" = "Formal Salaried\n(Reference)",
  "2" = "Self-\nEmployed",
  "3" = "Informal /\nCasual"
)

med_q4 <- median(manuf_wave$L1_q4_wtd_mean, na.rm = TRUE)

vuln_df <- df[L_IS_MANUF == 1 & work_cat_lag %in% c("1", "2", "3") & !is.na(L1_q4_wtd_mean), .(
  `Pure Contractual Casualisation` = 100 * w_mean(WORK_ONLY_DOWN_MOB, wgt_norm),
  `Occupational Task Downgrading`  = 100 * w_mean(OCC_ONLY_DOWN_MOB, wgt_norm),
  `Employment Exit (Job Loss)`     = 100 * w_mean(JOB_LOSS, wgt_norm)
), by = .(work_cat_lag, Regime = fifelse(L1_q4_wtd_mean >= med_q4,
                                         "High Cost Expectations (>= Median)",
                                         "Low Cost Expectations (< Median)"))]

vuln_long <- melt(vuln_df, id.vars = c("work_cat_lag", "Regime"),
                  variable.name = "Outcome", value.name = "Rate")
vuln_long[, Contract := factor(vuln_labels[work_cat_lag], levels = vuln_labels)]
vuln_long[, Regime := factor(Regime, levels = c("Low Cost Expectations (< Median)", "High Cost Expectations (>= Median)"))]

fig5 <- ggplot(vuln_long, aes(x = Contract, y = Rate, fill = Regime)) +
  geom_col(position = position_dodge(width = 0.72), width = 0.64, alpha = 0.92) +
  facet_wrap(~ Outcome, scales = "free_y", ncol = 3) +
  scale_fill_manual(values = c("#457B9D", "#D62828")) +
  coord_cartesian(clip = "off") +
  labs(
    title    = "Figure 5: Downward Mobility by Prior Contract Status and Expectation Regime",
    subtitle = "Transition rates (%) across high vs. low IIMA BIES forward cost expectation regimes (median split)",
    x        = "Prior Employment Arrangement (t-1)",
    y        = "Wave-to-Wave Transition Rate (%)",
    caption  = "Sources: CMIE-CPHS manufacturing workers (NIC 10–33) and IIMA Misra Centre BIES. Informal casualisation is structurally zero."
  ) +
  theme_paper +
  theme(
    axis.text.x = element_text(size = 8.5, angle = 0, hjust = 0.5, vjust = 1, lineheight = 0.95),
    plot.margin = margin(t = 12, r = 18, b = 12, l = 24)
  )

save_single(fig5, "Fig5_Contract_Vulnerability_DiD_Trends", w = 11.5, h = 5.6)


# FIGURE 6: MANUFACTURING VS. NON-MANUFACTURING COMPARISON

sec_df <- df[!is.na(L_IS_MANUF) & !is.na(WORK_DOWNWARD_MOB), .(
  `Downward Contract Mobility (%)` = 100 * w_mean(WORK_DOWNWARD_MOB, wgt_norm)
), by = .(WAVE_NO, Sector = fifelse(L_IS_MANUF == 1,
                                    "Manufacturing (NIC 10–33, BIES-Covered)",
                                    "Non-Manufacturing Sectors (Comparison)"))][order(WAVE_NO)]
sec_df <- sec_df[!is.na(`Downward Contract Mobility (%)`)]

fig6 <- ggplot(sec_df, aes(x = WAVE_NO, y = `Downward Contract Mobility (%)`,
                           colour = Sector, linetype = Sector)) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 2.2) +
  wave_axis +
  scale_colour_manual(values = c("#D62828", "#457B9D")) +
  scale_linetype_manual(values = c("solid", "dashed")) +
  labs(
    title    = "Figure 6: Downward Contractual Mobility — Manufacturing vs. Non-Manufacturing",
    subtitle = "Comparison of BIES-exposed manufacturing workers (NIC 10–33) against non-manufacturing workers across waves",
    x        = "CPHS Survey Wave",
    y        = "Downward Contract Mobility Rate (%)",
    caption  = "Source: CMIE-CPHS (Waves 26–37, within-wave normalised weights). Motivates Cross-Sector DiD in Robustness Table col. 7."
  ) +
  theme_paper

save_single(fig6, "Fig6_Manuf_vs_NonManuf_Placebo_Trends", w = 10, h = 5.6)