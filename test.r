library(readxl)
library(zoo)
library(forecast)  # Useful for time series analysis

cat("=== Starting Romania Macroeconomic Analysis ===\n")

# Load the Romania macroeconomic data set
RomaniaData <- read_xlsx("Data/Data_Romania.xlsx",
                         sheet = 1,
                         col_types = c("text", rep("numeric", 4)))

# Change the name of the first column
colnames(RomaniaData)[1] <- "Date"

# Format the date column (your quarters are in format Q1_2005, Q2_2005, etc.)
RomaniaData$Date <- as.yearqtr(RomaniaData$Date, format = "Q%q_%Y")

cat("Data loaded successfully:\n")
print(head(RomaniaData))
cat("\nData dimensions:", dim(RomaniaData), "\n\n")

# Define Inflation rate as ts object
Inflation <- ts(RomaniaData$`Inflation rate (%)`,
                start = c(2005, 1),
                end = c(2024, 4),
                frequency = 4)

# Define Interest rate as ts object
InterestRate <- ts(RomaniaData$`Interest_rate (%)`,
                   start = c(2005, 1),
                   end = c(2024, 4),
                   frequency = 4)

# Define RON/EUR exchange rate as ts object
RONEUR <- ts(RomaniaData$`RON/EUR`,
             start = c(2005, 1),
             end = c(2024, 4),
             frequency = 4)

# Define Unemployment rate as ts object
UnempRate <- ts(RomaniaData$`Unemp_rate (%)`,
                start = c(2005, 1),
                end = c(2024, 4),
                frequency = 4)

# Calculate growth rates if needed
InflationGrowth <- ts(diff(Inflation),
                      start = c(2005, 2),
                      frequency = 4)

# Basic Analysis and Summary Statistics
cat("=== SUMMARY STATISTICS ===\n")
cat("Inflation Rate Summary:\n")
print(summary(Inflation))
cat("\nInterest Rate Summary:\n")
print(summary(InterestRate))
cat("\nRON/EUR Exchange Rate Summary:\n")
print(summary(RONEUR))
cat("\nUnemployment Rate Summary:\n")
print(summary(UnempRate))

# Correlation Analysis
cat("\n=== CORRELATION MATRIX ===\n")
cor_matrix <- cor(cbind(Inflation, InterestRate, RONEUR, UnempRate))
print(round(cor_matrix, 3))

# Basic plots (will be displayed if running interactively, or save to file)
cat("\n=== GENERATING BASIC ANALYSIS ===\n")

# Create a simple output file with key metrics
output_file <- "Data/analysis_results.txt"
sink(output_file)

cat("Romania Macroeconomic Analysis Report\n")
cat("=====================================\n")
cat("Analysis Date:", format(Sys.Date(), "%Y-%m-%d"), "\n")
cat("Time Period: 2005 Q1 - 2024 Q4\n\n")

cat("Key Statistics:\n")
cat("--------------\n")
cat("Average Inflation Rate:", round(mean(Inflation), 2), "%\n")
cat("Average Interest Rate:", round(mean(InterestRate), 2), "%\n")
cat("Average Unemployment Rate:", round(mean(UnempRate), 2), "%\n")
cat("Average RON/EUR:", round(mean(RONEUR), 4), "\n\n")

cat("Correlation with Inflation:\n")
cat("Interest Rate:", round(cor(Inflation, InterestRate), 3), "\n")
cat("Exchange Rate:", round(cor(Inflation, RONEUR), 3), "\n")
cat("Unemployment:", round(cor(Inflation, UnempRate), 3), "\n")

sink()

cat("Analysis complete! Results saved to:", output_file, "\n")

# Generate a simple plot and save it
png("Data/time_series_plot.png", width = 1000, height = 800, res = 100)
par(mfrow = c(2, 2))
plot(Inflation, main = "Inflation Rate (%)", ylab = "%", col = "red")
plot(InterestRate, main = "Interest Rate (%)", ylab = "%", col = "blue")
plot(RONEUR, main = "RON/EUR Exchange Rate", ylab = "RON/EUR", col = "green")
plot(UnempRate, main = "Unemployment Rate (%)", ylab = "%", col = "orange")
dev.off()

cat("Plot saved to: Data/time_series_plot.png\n")
cat("=== Analysis Completed Successfully ===\n")