% =====================================================================
% Script: process_romania_data.m
% Purpose: Transform Romanian raw data into format for Dynare estimation
% =====================================================================

clear all; close all; clc;

%% 1. Load raw data
fprintf('Loading Romanian data...\n');

% Load with preserved variable names
opts = detectImportOptions('Romania.xlsx');
opts.VariableNamingRule = 'preserve';
data = readtable('Romania.xlsx', opts);

% Display first few rows to check
disp('Raw data preview:');
disp(data(1:5,:));

% Display actual column names
fprintf('\nActual column names in table:\n');
disp(data.Properties.VariableNames);

%% 2. Get correct column names (handling spaces)
% The column names have spaces, so we need to access them differently
colnames = data.Properties.VariableNames;

% Find columns (case-insensitive, partial match)
infl_col = find(contains(lower(colnames), 'inflation'));
rate_col = find(contains(lower(colnames), 'interest'));
eur_col = find(contains(lower(colnames), 'eur'));
unemp_col = find(contains(lower(colnames), 'unemp'));

fprintf('\nColumn indices found:\n');
fprintf('Inflation: %d, Interest: %d, EUR: %d, Unemployment: %d\n', ...
    infl_col, rate_col, eur_col, unemp_col);

%% 3. Extract data using column indices
inflation_data = data{:, infl_col};
interest_data = data{:, rate_col};
eur_data = data{:, eur_col};
unemp_data = data{:, unemp_col};

fprintf('\nChecking data format...\n');
fprintf('First inflation value: %.2f\n', inflation_data(1));
fprintf('Expected: 2.5\n');

%% 4. Convert percentages to decimals
obs_infl = inflation_data / 100;    % 2.5% → 0.025
obs_rate = interest_data / 100;     % 15.58% → 0.1558

%% 5. Calculate nominal depreciation (log difference of exchange rate)
% ds_t = log(S_t) - log(S_{t-1}) where S = RON/EUR
% Positive = depreciation (RON weakens), Negative = appreciation

log_exrate = log(eur_data);
obs_dep = [NaN; diff(log_exrate)];       % First obs is NaN (no lag)

fprintf('\nDepreciation calculated. Sample values:\n');
if length(eur_data) >= 2
    fprintf('Q2_2005: %.4f (RON went from %.2f to %.2f)\n', ...
        obs_dep(2), eur_data(1), eur_data(2));
    if obs_dep(2) < 0
        fprintf('         (Negative = RON appreciated/strengthened)\n');
    else
        fprintf('         (Positive = RON depreciated/weakened)\n');
    end
end

%% 6. Calculate output gap using Okun's Law
% Since you don't have GDP data, we'll use unemployment
% Okun's Law: output_gap ≈ -β * (unemployment - natural_rate)
% β ≈ 0.5 is standard, but can vary

unemp = unemp_data / 100;  % Convert to decimal

% Method A: HP filter to get natural rate (trend)
lambda_hp = 1600;  % Standard for quarterly data
unemp_trend = hpfilter(unemp, lambda_hp);
unemp_gap = unemp - unemp_trend;

% Apply Okun's coefficient (negative relationship)
okun_coeff = -0.5;  % Can adjust this (typical range: -0.3 to -0.7)
obs_ygap = okun_coeff * unemp_gap;

fprintf('\nOutput gap via Okun Law. Sample values:\n');
fprintf('Q1_2005: unemp=%.2f%%, trend=%.2f%%, gap=%.4f, ygap=%.4f\n', ...
    unemp(1)*100, unemp_trend(1)*100, unemp_gap(1), obs_ygap(1));

%% 7. Create output table for Dynare
output_data = table(obs_ygap, obs_infl, obs_rate, obs_dep);

% Display summary statistics
fprintf('\n=== Summary Statistics (Dynare format) ===\n');
fprintf('Variable      Mean      Std Dev    Min       Max\n');
fprintf('obs_ygap    %7.4f   %7.4f  %7.4f  %7.4f\n', ...
    mean(obs_ygap,'omitnan'), std(obs_ygap,'omitnan'), ...
    min(obs_ygap), max(obs_ygap));
fprintf('obs_infl    %7.4f   %7.4f  %7.4f  %7.4f\n', ...
    mean(obs_infl,'omitnan'), std(obs_infl,'omitnan'), ...
    min(obs_infl), max(obs_infl));
fprintf('obs_rate    %7.4f   %7.4f  %7.4f  %7.4f\n', ...
    mean(obs_rate,'omitnan'), std(obs_rate,'omitnan'), ...
    min(obs_rate), max(obs_rate));
fprintf('obs_dep     %7.4f   %7.4f  %7.4f  %7.4f\n', ...
    mean(obs_dep,'omitnan'), std(obs_dep,'omitnan'), ...
    min(obs_dep), max(obs_dep));

%% 8. Handle first observation (NaN in obs_dep)
% Option A: Drop first row
output_data_clean = output_data(2:end,:);
fprintf('\nDropping first observation (NaN depreciation). Rows: %d\n', ...
    height(output_data_clean));

%% 9. Save to Excel for Dynare
output_filename = 'romania_data.xlsx';
writetable(output_data_clean, output_filename);
fprintf('\nData saved to: %s\n', output_filename);

%% 10. Create plots to visually check the data
figure('Position', [100 100 1200 800]);

subplot(2,2,1);
plot(obs_ygap, 'LineWidth', 1.5, 'Color', [0 0.4470 0.7410]);
title('Output Gap (via Okun Law)');
ylabel('Deviation from potential');
xlabel('Quarters');
grid on;
yline(0, '--k', 'LineWidth', 0.5);

subplot(2,2,2);
plot(obs_infl*100, 'LineWidth', 1.5, 'Color', [0.8500 0.3250 0.0980]);
title('Inflation Rate');
ylabel('Percent (quarterly)');
xlabel('Quarters');
grid on;

subplot(2,2,3);
plot(obs_rate*100, 'LineWidth', 1.5, 'Color', [0.9290 0.6940 0.1250]);
title('Policy Interest Rate');
ylabel('Percent (annual)');
xlabel('Quarters');
grid on;

subplot(2,2,4);
plot(obs_dep*100, 'LineWidth', 1.5, 'Color', [0.4940 0.1840 0.5560]);
title('Nominal Depreciation (Δlog RON/EUR)');
ylabel('Percent (quarterly)');
xlabel('Quarters');
grid on;
yline(0, '--k', 'LineWidth', 0.5);

sgtitle('Romanian Macroeconomic Data for DSGE Estimation', 'FontSize', 14, 'FontWeight', 'bold');
saveas(gcf, 'romania_data_plots.png');
fprintf('Plots saved to: romania_data_plots.png\n');

%% 11. Display final data preview
fprintf('\n=== Final Processed Data (first 5 rows) ===\n');
disp(output_data_clean(1:min(5,height(output_data_clean)),:));

fprintf('\n=== Data Information ===\n');
fprintf('Total observations: %d\n', height(output_data_clean));
fprintf('Time period: %s to %s\n', data.Quarter{2}, data.Quarter{end});
fprintf('Coverage: %.1f years\n', height(output_data_clean)/4);

fprintf('\n✓ Data processing complete!\n');
fprintf('\nNext steps:\n');
fprintf('1. Check romania_data_plots.png to verify data looks reasonable\n');
fprintf('2. Update nk_open_est.mod: change datafile to ''romania_data.xlsx''\n');
fprintf('3. Run: dynare nk_open_est\n');

% =====================================================================
% Helper function: HP Filter
% =====================================================================
function trend = hpfilter(y, lambda)
    % Hodrick-Prescott filter
    % y: data series (column vector)
    % lambda: smoothing parameter (1600 for quarterly)
    
    T = length(y);
    I = speye(T);
    D = spdiags(ones(T-2,1)*[1 -2 1], 0:2, T-2, T);
    trend = (I + lambda * (D' * D)) \ y;
end