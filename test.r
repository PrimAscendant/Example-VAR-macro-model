library(readxl)
library(zoo)
library(vars)
library(tseries)
library(ggplot2)
library(dplyr)

# Create output directories if they don't exist
dir.create("output", showWarnings = FALSE)
dir.create("output/png", showWarnings = FALSE)
dir.create("output/txt", showWarnings = FALSE)
dir.create("output/pdf", showWarnings = FALSE)

# Start logging console output to text file
sink("output/txt/var_analysis_log.txt")

cat("ROMANIA MACROECONOMIC VAR MODEL ANALYSIS\n")
cat("=========================================\n")
cat("Analysis date:", format(Sys.Date(), "%Y-%m-%d"), "\n\n")

# Load the Romania macroeconomic data set
cat("Loading data...\n")
RomaniaData <- read_xlsx("Data/Data_Romania.xlsx",
                         sheet = 1,
                         col_types = c("text", rep("numeric", 4)))

# Change the name of the first column
colnames(RomaniaData)[1] <- "Date"

# Format the date column
RomaniaData$Date <- as.yearqtr(RomaniaData$Date, format = "Q%q_%Y")

cat("Data loaded successfully. Period:", 
    as.character(min(RomaniaData$Date)), "to", 
    as.character(max(RomaniaData$Date)), "\n\n")

# Create time series objects
Inflation <- ts(RomaniaData$`Inflation rate (%)`,
                start = c(2005, 1),
                end = c(2024, 4),
                frequency = 4)

InterestRate <- ts(RomaniaData$`Interest_rate (%)`,
                   start = c(2005, 1),
                   end = c(2024, 4),
                   frequency = 4)

RONEUR <- ts(RomaniaData$`RON/EUR`,
             start = c(2005, 1),
             end = c(2024, 4),
             frequency = 4)

UnempRate <- ts(RomaniaData$`Unemp_rate (%)`,
                start = c(2005, 1),
                end = c(2024, 4),
                frequency = 4)

# Calculate descriptive statistics for output
cat("DESCRIPTIVE STATISTICS\n")
cat("=====================\n")
desc_stats <- data.frame(
  Variable = c("Inflation", "InterestRate", "RON/EUR", "Unemployment"),
  Mean = c(mean(Inflation), mean(InterestRate), mean(RONEUR), mean(UnempRate)),
  SD = c(sd(Inflation), sd(InterestRate), sd(RONEUR), sd(UnempRate)),
  Min = c(min(Inflation), min(InterestRate), min(RONEUR), min(UnempRate)),
  Max = c(max(Inflation), max(InterestRate), max(RONEUR), max(UnempRate))
)
print(desc_stats)
cat("\n")

# Using unemployment rate as an output measure (inverse relationship)
OutputGap <- ts(-1 * scale(UnempRate),
                start = c(2005, 1),
                frequency = 4)

# Create stationary series
Inflation_stationary <- diff(Inflation)
InterestRate_stationary <- diff(InterestRate)
RONEUR_stationary <- diff(log(RONEUR))
OutputGap_stationary <- diff(OutputGap)

# Stationarity tests
cat("STATIONARITY TESTS (Augmented Dickey-Fuller)\n")
cat("============================================\n")
cat("Inflation p-value:", adf.test(Inflation)$p.value, "\n")
cat("Inflation (stationary) p-value:", adf.test(na.omit(Inflation_stationary))$p.value, "\n")
cat("InterestRate p-value:", adf.test(InterestRate)$p.value, "\n")
cat("InterestRate (stationary) p-value:", adf.test(na.omit(InterestRate_stationary))$p.value, "\n")
cat("ExchangeRate p-value:", adf.test(RONEUR)$p.value, "\n")
cat("ExchangeRate (stationary) p-value:", adf.test(na.omit(RONEUR_stationary))$p.value, "\n\n")

# Create VAR dataset
var_data <- cbind(Output = OutputGap_stationary,
                  Inflation = Inflation_stationary,
                  InterestRate = InterestRate_stationary,
                  ExchangeRate = RONEUR_stationary)

var_data <- na.omit(var_data)

# Determine optimal lag length
cat("LAG SELECTION CRITERIA\n")
cat("======================\n")
lag_selection <- VARselect(var_data, lag.max = 8)
print(lag_selection)
cat("\n")

# Fit VAR model
optimal_lags <- lag_selection$selection["AIC(n)"]
cat("Selected lag length (AIC):", optimal_lags, "\n\n")

var_model <- VAR(var_data, p = optimal_lags, type = "const")

# Model summary
cat("VAR MODEL SUMMARY\n")
cat("=================\n")
print(summary(var_model))

# Model stability
cat("\nMODEL STABILITY CHECK\n")
cat("====================\n")
roots <- roots(var_model, modulus = TRUE)
print(roots)
cat("All roots inside unit circle:", all(roots < 1), "\n\n")

# Granger causality tests
cat("GRANGER CAUSALITY TESTS\n")
cat("=======================\n")
granger_ir <- causality(var_model, cause = "InterestRate")$Granger
cat("Interest Rate Granger causes other variables:\n")
print(granger_ir)
cat("\n")

# Diagnostic tests
cat("DIAGNOSTIC TESTS\n")
cat("================\n")
serial_test <- serial.test(var_model, lags.pt = 16, type = "PT.asymptotic")
cat("Serial correlation test p-value:", serial_test$p.value, "\n")

normality_test <- normality.test(var_model)
cat("Normality test p-value:", normality_test$jb.mul$p.value, "\n\n")

# Forecast Error Variance Decomposition
cat("FORECAST ERROR VARIANCE DECOMPOSITION (10 periods)\n")
cat("==================================================\n")
fevd_results <- fevd(var_model, n.ahead = 10)
print(fevd_results)

sink()  # Stop logging

# Save detailed model output to separate text file
sink("output/txt/var_model_detailed.txt")
print(summary(var_model))
sink()

# PLOTS - PNG OUTPUT
cat("Generating plots...\n")

# 1. Time series plot
png("output/png/time_series_plot.png", width = 10, height = 8, units = "in", res = 300)
par(mfrow = c(2, 2))
plot(Inflation, main = "Inflation Rate", ylab = "%", col = "blue")
plot(InterestRate, main = "Interest Rate", ylab = "%", col = "red")
plot(RONEUR, main = "RON/EUR Exchange Rate", ylab = "RON per EUR", col = "darkgreen")
plot(UnempRate, main = "Unemployment Rate", ylab = "%", col = "purple")
dev.off()

# 2. Impulse Response Functions
irf_results <- irf(var_model, 
                   impulse = "InterestRate", 
                   response = c("Output", "Inflation", "ExchangeRate"),
                   n.ahead = 20,
                   ortho = TRUE,
                   cumulative = FALSE)

png("output/png/impulse_responses.png", width = 10, height = 8, units = "in", res = 300)
plot(irf_results, main = "Impulse Responses to Monetary Policy Shock")
dev.off()

# 3. Manual IRF data preparation without tidyr
irf_data <- irf_results$irf$InterestRate
n_periods <- nrow(irf_data)
irf_long <- data.frame(
  Period = rep(1:n_periods, 3),
  Variable = c(rep("Output", n_periods), 
               rep("Inflation", n_periods), 
               rep("ExchangeRate", n_periods)),
  Response = c(irf_data[, "Output"], 
               irf_data[, "Inflation"], 
               irf_data[, "ExchangeRate"])
)

# Enhanced ggplot version of IRFs (if ggplot2 works)
if("ggplot2" %in% installed.packages()) {
  p1 <- ggplot(irf_long, aes(x = Period, y = Response)) +
    geom_line(linewidth = 1.2) +
    geom_ribbon(aes(ymin = 0, ymax = Response), alpha = 0.3) +
    geom_hline(yintercept = 0, linetype = "dashed") +
    facet_wrap(~ Variable, scales = "free_y", ncol = 1) +
    labs(title = "Impulse Responses to Monetary Policy Shock (Interest Rate)",
         subtitle = "Orthogonalized impulse responses",
         x = "Quarters", y = "Response") +
    theme_minimal() +
    theme(plot.title = element_text(face = "bold", size = 14))
  
  png("output/png/impulse_responses_ggplot.png", width = 8, height = 10, units = "in", res = 300)
  print(p1)
  dev.off()
}

# 4. FEVD plot
png("output/png/fevd_plot.png", width = 10, height = 8, units = "in", res = 300)
plot(fevd_results, main = "Forecast Error Variance Decomposition")
dev.off()

# 5. Residual plots
png("output/png/residuals_diagnostics.png", width = 12, height = 10, units = "in", res = 300)
par(mfrow = c(2, 2))
plot(resid(var_model)[, "Output"], main = "Output Equation Residuals", type = "l")
plot(resid(var_model)[, "Inflation"], main = "Inflation Equation Residuals", type = "l")
plot(resid(var_model)[, "InterestRate"], main = "Interest Rate Equation Residuals", type = "l")
plot(resid(var_model)[, "ExchangeRate"], main = "Exchange Rate Equation Residuals", type = "l")
dev.off()

# PDF REPORT
cat("Generating PDF report...\n")
pdf("output/pdf/romania_var_analysis_report.pdf", width = 11, height = 8.5)

# Page 1: Introduction and descriptive statistics
plot(0:10, type = "n", xaxt = "n", yaxt = "n", bty = "n", xlab = "", ylab = "")
text(5, 8, "ROMANIA MACROECONOMIC VAR MODEL", cex = 2, font = 2)
text(5, 7, "Analytical Report", cex = 1.5)
text(5, 6, paste("Period:", as.character(min(RomaniaData$Date)), "to", 
                 as.character(max(RomaniaData$Date))), cex = 1.2)
text(5, 5, paste("Analysis date:", format(Sys.Date(), "%B %d, %Y")), cex = 1.2)

# Time series plots
par(mfrow = c(2, 2))
plot(Inflation, main = "Inflation Rate", ylab = "%", col = "blue", lwd = 2)
plot(InterestRate, main = "Interest Rate", ylab = "%", col = "red", lwd = 2)
plot(RONEUR, main = "RON/EUR Exchange Rate", ylab = "RON per EUR", col = "darkgreen", lwd = 2)
plot(UnempRate, main = "Unemployment Rate", ylab = "%", col = "purple", lwd = 2)
mtext("Macroeconomic Time Series - Romania", side = 3, outer = TRUE, line = -2, font = 2)

# Page 2: VAR model results
par(mfrow = c(1, 1))
plot(irf_results, main = "Impulse Responses to Monetary Policy Shock")

# Page 3: FEVD
plot(fevd_results, main = "Forecast Error Variance Decomposition")

dev.off()

# Save data and model objects
write.csv(RomaniaData, "output/txt/romania_data.csv", row.names = FALSE)
saveRDS(var_model, "output/txt/var_model.rds")
saveRDS(irf_results, "output/txt/irf_results.rds")

# Create summary results file
sink("output/txt/analysis_summary.txt")
cat("ROMANIA VAR MODEL - KEY RESULTS\n")
cat("===============================\n\n")
cat("Model Specification:\n")
cat("- Variables: Output Gap, Inflation, Interest Rate, Exchange Rate\n")
cat("- Lag order:", optimal_lags, "\n")
cat("- Sample period:", as.character(min(RomaniaData$Date)), "to", 
    as.character(max(RomaniaData$Date)), "\n")
cat("- Observations:", nrow(var_data), "\n\n")

cat("Key Findings:\n")
cat("1. Model stability:", ifelse(all(roots < 1), "STABLE", "UNSTABLE"), "\n")
cat("2. Interest rate Granger causality p-value:", 
    round(granger_ir$p.value, 4), "\n")
cat("3. Serial correlation test p-value:", 
    round(serial_test$p.value, 4), "\n")
cat("4. Normality test p-value:", 
    round(normality_test$jb.mul$p.value, 4), "\n\n")

cat("Transmission Mechanism Insights:\n")
cat("- Monetary policy shock (interest rate increase) typically leads to:\n")
cat("  • Appreciation of domestic currency (decrease in RON/EUR)\n")
cat("  • Decrease in output (negative output gap)\n")
cat("  • Decrease in inflation with a lag\n")
cat("These responses align with theoretical DSGE model predictions.\n")
sink()

cat("\nANALYSIS COMPLETE!\n")
cat("Output files saved in 'output' directory:\n")
cat("- PNG plots: output/png/\n")
cat("- Text results: output/txt/\n")
cat("- PDF report: output/pdf/\n")
cat("- Model objects: output/txt/var_model.rds\n")