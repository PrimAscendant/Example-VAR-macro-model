%% === Grab DSGE IRFs from oo_.irfs and overlay with VAR ===
% Requirements:
% - You already ran Dynare and have `oo_` in workspace
% - Policy rate variable is named `i` in the DSGE
% - Your VAR IRFs matrix is `irfs` with columns: [x, pi, i, ds]
% - Your existing figure with the 2x2 subplots is still current

% ---- 1) Find the shock suffix used for policy-rate shock in Dynare ----
allf = fieldnames(oo_.irfs);
% Look for fields that start with 'i_' (policy rate responses)
cand = allf(startsWith(allf, 'i_'));
assert(~isempty(cand), 'Could not find IRF field for policy rate in oo_.irfs (expected something like i_e_i).');

% Take the first match and get its suffix, e.g. '_e_i'
suffix = extractAfter(cand{1}, 'i');   % includes leading underscore(s), e.g. '_e_i'

% Helper: fetch IRF for variable `v` if it exists
fetch_irf = @(v) (isfield(oo_.irfs, [v suffix])) .* oo_.irfs.( [v suffix] );
% The .* trick returns 0 if missing, but we’ll handle empties below.

% ---- 2) Pull variables (some may be missing in your DSGE) ----
dsge_x  = [];
dsge_pi = [];
dsge_i  = [];
dsge_ds = [];

if isfield(oo_.irfs, ['x'  suffix]), dsge_x  = oo_.irfs.(['x'  suffix]); end
if isfield(oo_.irfs, ['pi' suffix]), dsge_pi = oo_.irfs.(['pi' suffix]); end
if isfield(oo_.irfs, ['i'  suffix]), dsge_i  = oo_.irfs.(['i'  suffix]); end
% Depreciation IRF might be called 'ds' in your model (Δs)
if isfield(oo_.irfs, ['ds' suffix]), dsge_ds = oo_.irfs.(['ds' suffix]); end

assert(~isempty(dsge_i), 'Could not locate the interest-rate IRF in oo_.irfs (expected field like i%s).', suffix);

% ---- 3) Normalize DSGE IRFs to a 1 pp impact on i at t=0 (like your VAR) ----
impact_idx = 1;  % Dynare IRFs start at t=0 as the first element
scale = 1;
if abs(dsge_i(impact_idx)) > 0
    scale = 1 / dsge_i(impact_idx);
else
    nz = find(abs(dsge_i) > 0, 1, 'first');
    if ~isempty(nz), scale = 1 / dsge_i(nz); end
end
if ~isempty(dsge_x),  dsge_x  = dsge_x  * scale; end
if ~isempty(dsge_pi), dsge_pi = dsge_pi * scale; end
if ~isempty(dsge_i),  dsge_i  = dsge_i  * scale; end
if ~isempty(dsge_ds), dsge_ds = dsge_ds * scale; end

% ---- 4) Align horizons with your VAR figure ----
H_var  = size(irfs,1) - 1;      % your existing VAR horizon
% Use the longest available DSGE series among what we’ll plot
H_dsge = 0;
if ~isempty(dsge_x),  H_dsge = max(H_dsge, numel(dsge_x)-1);  end
if ~isempty(dsge_pi), H_dsge = max(H_dsge, numel(dsge_pi)-1); end
if ~isempty(dsge_i),  H_dsge = max(H_dsge, numel(dsge_i)-1);  end
if ~isempty(dsge_ds), H_dsge = max(H_dsge, numel(dsge_ds)-1); end

Hc = min(H_var, H_dsge);
tc = 0:Hc;

ix_x  = 1;  % columns in your VAR irfs: [x, pi, i, ds]
ix_pi = 2;
ix_i  = 3;
ix_ds = 4;

% ---- 5) Overlay on your existing 2x2 figure ----
figure(gcf);

% x
subplot(2,2,1); hold on;
p1 = plot(tc, irfs(1:Hc+1, ix_x), 'b-', 'LineWidth', 1.8);
if ~isempty(dsge_x)
    p2 = plot(tc, dsge_x(1:Hc+1), 'r--', 'LineWidth', 1.8);
    legend([p1 p2], {'VAR','DSGE'}, 'Location','best'); legend boxoff;
else
    legend(p1, {'VAR'}, 'Location','best'); legend boxoff;
end

% pi
subplot(2,2,2); hold on;
p1 = plot(tc, irfs(1:Hc+1, ix_pi), 'b-', 'LineWidth', 1.8);
if ~isempty(dsge_pi)
    p2 = plot(tc, dsge_pi(1:Hc+1), 'r--', 'LineWidth', 1.8);
    legend([p1 p2], {'VAR','DSGE'}, 'Location','best'); legend boxoff;
else
    legend(p1, {'VAR'}, 'Location','best'); legend boxoff;
end

% i
subplot(2,2,3); hold on;
p1 = plot(tc, irfs(1:Hc+1, ix_i), 'b-', 'LineWidth', 1.8);
p2 = plot(tc, dsge_i(1:Hc+1),      'r--', 'LineWidth', 1.8);
legend([p1 p2], {'VAR','DSGE'}, 'Location','best'); legend boxoff;

% Δs (if present in DSGE)
subplot(2,2,4); hold on;
p1 = plot(tc, irfs(1:Hc+1, ix_ds), 'b-', 'LineWidth', 1.8);
if ~isempty(dsge_ds)
    p2 = plot(tc, dsge_ds(1:Hc+1), 'r--', 'LineWidth', 1.8);
    legend([p1 p2], {'VAR','DSGE'}, 'Location','best'); legend boxoff;
else
    legend(p1, {'VAR'}, 'Location','best'); legend boxoff;
end

% Update title to reflect the overlay
sgtitle('VAR vs DSGE: IRFs to a 1 pp policy-rate shock (Cholesky [x,\pi,ds,\Deltai])');

fprintf('Overlay complete. Normalized DSGE (red dashed) vs VAR (blue).\n');
