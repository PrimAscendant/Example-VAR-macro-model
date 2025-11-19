%% VAR(1) for macro variables: ygap, infl, dep, Δrate
% - Cholesky identification (ordering: [ygap, infl, rate, dep])
% - Normalizes to a 1 percentage point (1 pp) interest rate shock
% - Data assumed in percent units (not *100 or *400)
% - Produces 20-quarter IRFs

clear; clc; close all;

%% === 1) User settings ===
datafile = 'Romania.xlsx';         % your processed data
sheet    = 'Sheet1';                 % sheet name
varnames = {'obs_ygap','obs_infl', 'obs_rate', 'obs_dep'};  % variables
horizon  = 20;                       % IRF horizon (quarters)
p        = 1;                        % VAR(1)
order    = [1 2 3 4];                % [ygap, infl, dep, rate]
mp_idx   = 3;                        % policy shock = 4th variable (rate)

%% === 2) Load data ===
T = readtable(datafile, 'Sheet', sheet);
assert(all(ismember(varnames, T.Properties.VariableNames)), ...
    'Data must contain: %s', strjoin(varnames, ', '));
X = T{:, varnames};
X = rmmissing(X);
[Tobs, k] = size(X);
fprintf('Loaded %d observations, %d variables.\n', Tobs, k);

%% === 3) Build lag matrices for VAR(1) with constant ===
Y = X(2:end, :);                     % dependent vars
Z = [ones(Tobs-1,1), X(1:end-1,:)];  % constant + 1 lag
B = Z \ Y;                           % OLS estimate
E = Y - Z*B;                         % residuals
Sigma_u = (E'*E) / (size(E,1) - k - 1);   % residual covariance

% Separate coefficients
c = B(1,:)';                         % constant (kx1)
A = B(2:end,:)';                     % lag coefficients (kxk)

%% === 4) Cholesky identification ===
S = chol(Sigma_u, 'lower');          % lower-triangular impact matrix

%% === 5) Compute IRFs ===
F = A;                               % VAR(1) → companion = A
irfs = zeros(horizon+1, k);
irfs(1,:) = S(:, mp_idx)';           % impact period (t=0)
for t = 2:horizon+1
    irfs(t,:) = (F^(t-1) * S(:, mp_idx))';
end

%% === 6) Normalize to 1 percentage point interest rate increase ===
scale = 1 / irfs(1, mp_idx);         % scale so Δrate(0) = 1 pp
irfs = irfs * scale;

%% === 7) Plot IRFs ===
t = 0:horizon;
labels = {'Output gap (x,%)','Inflation (\pi,%)',...
          'Policy rate (pp)','Depreciation (\Delta s,%)',};

figure('Name','VAR(1) IRFs to 1% policy rate shock','Color','w');
for j = 1:k
    subplot(2,2,order(j));  % use order(j) instead of j
    temp=order(j);
    plot(t, irfs(:,j), 'b-', 'LineWidth', 1.8); hold on;
    yline(0,'k:');
    grid on; xlim([0 horizon]);
    title(labels{j});
    xlabel('Quarters');
end
labels_reordered = labels(order);
sgtitle('Impulse responses to 1 percentage point policy rate shock (Cholesky [x,π,dep,i])');

fprintf('Done. IRFs computed and normalized to 1 pp interest rate shock.\n');

