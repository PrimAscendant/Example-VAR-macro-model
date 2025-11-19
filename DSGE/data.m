%% Prepare macro data (no Date column)
% Input Excel file: columns must be named GDP, CPI, FX, IR
% GDP  - real GDP level
% CPI  - price index level (seasonal)
% FX   - local currency per foreign currency (e.g., SEK/USD)
% IR   - interest rate, percent (level)
%
% Output: Romania.xlsx with columns:
%   obs_ygap (GDP gap, %), obs_infl (ann. pp), obs_rate (%), obs_dep (ann. pp)

clear; clc;

%% === User settings ===
datafile = 'raw_data.xlsx';   % input Excel file
sheet    = 'Sheet1';          % sheet name

%% === 1) Import ===
T = readtable(datafile, 'Sheet', sheet);
disp('Imported columns:');
disp(T.Properties.VariableNames);

assert(all(ismember({'GDP','CPI','FX','IR'}, T.Properties.VariableNames)), ...
    'Excel file must contain variables: GDP, CPI, FX, IR');

GDP = T.GDP;
CPI = T.CPI;
FX  = T.FX;
IR  = T.IR;

%% === 2) GDP: log + HP filter ===
obs_ygap = GDP;                            

%% === 3) CPI: seasonal adjust + log differences ×400 ===
% Simple centered moving average to remove seasonality
CPI_sa = movmean(CPI, [2 2], 'omitnan');
obs_infl = diff(log(CPI_sa));                 % annualized quarterly inflation
obs_infl = [NaN; obs_infl];                         % pad first obs

%% === 4) FX: log differences ×400 ===
obs_dep = diff(log(FX));                      % annualized nominal depreciation
obs_dep = [NaN; obs_dep];                           % pad first obs

%% === 5) Interest rate: keep as is ===
obs_rate = IR/400;                                      % already in percent
%obs_rate = diff(IR/400);                 % annualized quarterly inflation
%obs_rate = [NaN; obs_rate];                         % pad first obs

%% === 6) Combine and save ===
out = table(obs_ygap, obs_infl, obs_rate, obs_dep);
out = rmmissing(out);                               % drop first NaN row

writetable(out, 'Romania.xlsx');
disp('✅ Saved transformed dataset: Romania.xlsx');
disp(out(1:5,:));                                   % preview first 5 rows

%% === 7) Quick plot sanity check ===
figure('Color','w');
subplot(2,2,1); plot(obs_ygap); title('Output gap (%)'); grid on;
subplot(2,2,2); plot(obs_infl); title('Inflation (ann. pp)'); grid on;
subplot(2,2,3); plot(obs_rate); title('Interest rate (%)'); grid on;
subplot(2,2,4); plot(obs_dep);  title('Depreciation (ann. pp)'); grid on;
sgtitle('Transformed macro data ready for VAR/DSGE');
