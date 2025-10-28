# Load required libraries
library(readxl)
library(vars)
library(ggplot2)

# Create a simple string repetition function to replace %R%
rep_str <- function(char, times) {
  paste(rep(char, times), collapse = "")
}

# Create folder for plots
if (!dir.exists("VAR_Results")) {
  dir.create("VAR_Results")
}
if (!dir.exists("VAR_Results/plots")) {
  dir.create("VAR_Results/plots")
}

# Read data from Excel
data <- read_excel("Data/Data_Romania.xlsx")

# Display column names to verify
print("Column names:")
print(names(data))

# Clean column names (remove spaces and special characters)
names(data) <- c("Quarter", "Inflation", "Interest_rate", "RON_EUR", "Unemp_rate")

# Convert to time series object (starting Q1 2005, quarterly data)
data_ts <- ts(data[, c("Inflation", "Interest_rate", "RON_EUR", "Unemp_rate")], 
              start = c(2005, 1), 
              frequency = 4)

# Plot original data
png("VAR_Results/plots/01_original_data.png", width = 1200, height = 800, res = 120)
plot(data_ts, main = "Romanian Economic Indicators (2005-2024)")
dev.off()

# Determine optimal lag order
lag_selection <- VARselect(data_ts, lag.max = 8, type = "const")
print("Lag Selection Criteria:")
print(lag_selection$selection)

# Use the optimal lag (or specify p = 2 as in your original code)
optimal_lag <- lag_selection$selection["AIC(n)"]
print(paste("Optimal lag selected:", optimal_lag))

# Estimate VAR model
model <- VAR(data_ts, p = optimal_lag, type = "const")

# Save model summary
sink("VAR_Results/model_summary.txt")
cat(rep_str("=", 80), "\n")
cat("VAR MODEL SUMMARY\n")
cat(rep_str("=", 80), "\n\n")
summary(model)
cat("\n\n")
cat(rep_str("=", 80), "\n")
cat("VARIANCE-COVARIANCE MATRIX\n")
cat(rep_str("=", 80), "\n\n")
print(summary(model)$covres)
cat("\n\n")
cat(rep_str("=", 80), "\n")
cat("CORRELATION MATRIX\n")
cat(rep_str("=", 80), "\n\n")
print(summary(model)$corres)
cat("\n\n")
cat(rep_str("=", 80), "\n")
cat("CHOLESKY DECOMPOSITION\n")
cat(rep_str("=", 80), "\n\n")
print(t(chol(summary(model)$covres)))
sink()

# ===== IMPULSE RESPONSE FUNCTIONS =====

# Get variable names
var_names <- colnames(data_ts)

# Non-orthogonalized IRFs (all combinations)
png("VAR_Results/plots/02_irf_non_orthogonal_all.png", width = 1400, height = 1000, res = 120)
feir_all <- irf(model, n.ahead = 20, ortho = FALSE, runs = 1000, seed = 12345)
plot(feir_all, main = "Non-Orthogonalized Impulse Response Functions")
dev.off()

# Orthogonalized IRFs (all combinations)
png("VAR_Results/plots/03_irf_orthogonal_all.png", width = 1400, height = 1000, res = 120)
oir_all <- irf(model, n.ahead = 20, ortho = TRUE, runs = 1000, seed = 12345)
plot(oir_all, main = "Orthogonalized Impulse Response Functions")
dev.off()

# Individual IRFs for each impulse-response pair
counter <- 4
for (imp in var_names) {
  for (resp in var_names) {
    # Non-orthogonalized
    feir <- irf(model, impulse = imp, response = resp,
                n.ahead = 20, ortho = FALSE, runs = 1000, seed = 12345)
    png(paste0("VAR_Results/plots/", sprintf("%02d", counter), 
               "_irf_non_orth_", imp, "_to_", resp, ".png"), 
        width = 800, height = 600, res = 120)
    plot(feir, main = paste("Non-Orth IRF:", imp, "->", resp))
    dev.off()
    counter <- counter + 1
    
    # Orthogonalized
    oir <- irf(model, impulse = imp, response = resp,
               n.ahead = 20, ortho = TRUE, runs = 1000, seed = 12345)
    png(paste0("VAR_Results/plots/", sprintf("%02d", counter), 
               "_irf_orth_", imp, "_to_", resp, ".png"), 
        width = 800, height = 600, res = 120)
    plot(oir, main = paste("Orth IRF:", imp, "->", resp))
    dev.off()
    counter <- counter + 1
  }
}

# ===== VARIANCE DECOMPOSITION =====

# Forecast Error Variance Decomposition
fevd_result <- fevd(model, n.ahead = 20)

# Plot FEVD for all variables
png("VAR_Results/plots/variance_decomposition_all.png", width = 1400, height = 1000, res = 120)
plot(fevd_result, main = "Forecast Error Variance Decomposition")
dev.off()

# Individual FEVD plots
for (i in 1:length(var_names)) {
  png(paste0("VAR_Results/plots/variance_decomp_", var_names[i], ".png"), 
      width = 800, height = 600, res = 120)
  plot(fevd_result, plot.type = "single", which = i,
       main = paste("FEVD:", var_names[i]))
  dev.off()
}

# Save FEVD tables
sink("VAR_Results/variance_decomposition.txt")
cat(rep_str("=", 80), "\n")
cat("FORECAST ERROR VARIANCE DECOMPOSITION\n")
cat(rep_str("=", 80), "\n\n")
print(fevd_result)
sink()

# ===== CREATE COMPREHENSIVE PDF REPORT =====

pdf("VAR_Results/VAR_Analysis_Report.pdf", width = 11, height = 8.5)

# Title page
plot.new()
text(0.5, 0.7, "VAR Model Analysis Report", cex = 2.5, font = 2)
text(0.5, 0.6, "Romanian Economic Indicators", cex = 1.8)
text(0.5, 0.5, paste("Period: Q1 2005 - Q4 2024"), cex = 1.3)
text(0.5, 0.4, paste("Model: VAR(", optimal_lag, ")", sep = ""), cex = 1.3)
text(0.5, 0.3, format(Sys.Date(), "%B %d, %Y"), cex = 1.1)

# Original data plot
plot(data_ts, main = "Romanian Economic Indicators (2005-2024)", 
     col = c("blue", "red", "green", "purple"), lwd = 2)

# Model diagnostics
plot.new()
text(0.5, 0.9, "Model Summary", cex = 2, font = 2)
text(0.1, 0.8, paste("Lag order selected:", optimal_lag), cex = 1.2, adj = 0)
text(0.1, 0.75, paste("Number of observations:", nrow(data_ts) - optimal_lag), cex = 1.2, adj = 0)
text(0.1, 0.70, paste("Variables:", paste(var_names, collapse = ", ")), cex = 1.2, adj = 0)

# Residual diagnostics
par(mfrow = c(2, 2))
for (i in 1:min(4, length(var_names))) {
  acf(residuals(model)[, i], main = paste("ACF:", var_names[i]))
}

# Non-Orthogonalized IRFs
par(mfrow = c(1, 1))
plot(feir_all, main = "Non-Orthogonalized Impulse Response Functions")

# Orthogonalized IRFs
plot(oir_all, main = "Orthogonalized Impulse Response Functions (Cholesky)")

# Variance Decomposition
plot(fevd_result, main = "Forecast Error Variance Decomposition")

# Individual FEVD for each variable
for (i in 1:length(var_names)) {
  plot(fevd_result, plot.type = "single", which = i,
       main = paste("Variance Decomposition:", var_names[i]))
}

# Add tables of variance decomposition
for (i in 1:length(var_names)) {
  plot.new()
  text(0.5, 0.95, paste("Variance Decomposition Table:", var_names[i]), 
       cex = 1.5, font = 2)
  
  # Create table
  fevd_table <- fevd_result[[i]]
  n_rows <- min(10, nrow(fevd_table))  # Show first 10 periods
  
  # Simple text output
  y_pos <- 0.85
  line_height <- 0.08
  
  # Header
  header_text <- paste(c("Period", var_names), collapse = "    ")
  text(0.5, y_pos, header_text, cex = 0.9, font = 2, family = "mono")
  y_pos <- y_pos - line_height
  
  # Data rows
  for (row in 1:n_rows) {
    row_text <- paste(c(sprintf("%2d", row), 
                        sprintf("%6.2f", fevd_table[row, ])), 
                      collapse = "  ")
    text(0.5, y_pos, row_text, cex = 0.8, family = "mono")
    y_pos <- y_pos - line_height
  }
}

dev.off()

# Print completion message
cat("\n")
cat(rep_str("=", 80), "\n")
cat("ANALYSIS COMPLETE!\n")
cat(rep_str("=", 80), "\n")
cat("\nResults saved to:\n")
cat("  - Folder: VAR_Results/plots/\n")
cat("  - PDF Report: VAR_Results/VAR_Analysis_Report.pdf\n")
cat("  - Model Summary: VAR_Results/model_summary.txt\n")
cat("  - Variance Decomposition: VAR_Results/variance_decomposition.txt\n")
cat(rep_str("=", 80), "\n")