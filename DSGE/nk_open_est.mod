// =====================================================================
// Small-Open-Economy NK (quarterly, linearized) — Estimation-ready
// Observables: obs_ygap (x), obs_infl (pi), obs_rate (i), obs_dep (ds)
// Data file must have columns: obs_ygap, obs_infl, obs_rate, obs_dep
// =====================================================================

var
    x      // output gap
    pi     // domestic inflation
    i      // policy rate
    rn     // natural real rate
    q      // real exchange rate (↑ = real depreciation)
    ds     // nominal depreciation Δs = s - s(-1)
    rp     // risk premium
    istar  // foreign short rate (kept at 0)
    pistar // foreign inflation (kept at 0)

    // observables (measurement equations below)
    obs_ygap obs_infl obs_rate obs_dep
;

varexo
    e_i     // monetary policy shock
    e_cp    // cost-push shock (inflation)
    e_rn    // natural-rate shock
    e_rp    // risk-premium shock
;

// ---------------- Parameters ----------------
parameters
    beta sigma theta
    h iota alpha
    phi_pi phi_x rho_i rho_rn rho_rp
    b_f b_b kappa_hat
;

// ----------- Fixed/calibrated (as in your working file) -----------
beta  = 0.99;
sigma = 1.0;
theta = 0.75;

h     = 0.60;   //
iota  = 0.30;   //
alpha = 0.40;   //

phi_pi = 1.50;  // 
phi_x  = 0.50;  //
rho_i  = 0.50;  // 

rho_rn = 0.80;  // prior mean; will be estimated
rho_rp = 0.70;  // prior mean; will be estimated

// Derived NKPC parameters (functions of theta, beta, iota)
b_f       = beta / (1 + beta*iota);
b_b       = iota / (1 + beta*iota);
kappa_hat = ((1 - theta)*(1 - beta*theta)/theta) / (1 + beta*iota);

// ------------------------- Model ------------------------------
model(linear);

    // IS with habits and openness
    //x = x(+1) - ((1 - h)/sigma)*( i - pi(+1) - rn ) + alpha*q;
    x=x(+1)-((1-h)/sigma)*(i-pi(+1)-rn)+alpha*q;

    // NKPC with indexation and openness (+ cost-push shock)
    pi = b_f*pi(+1) + b_b*pi(-1) + kappa_hat*( x - alpha*q ) + e_cp;

    // Monetary policy rule (Taylor with smoothing)
    i = rho_i*i(-1) + (1 - rho_i)*( phi_pi*pi + phi_x*x ) + e_i;

    // UIP for real exchange rate
    q = q(+1) - ( i - istar - rp );

    // Accounting: Δq = Δs + (π* − π)  ⇒ use ds to keep stationarity
    q - q(-1) = ds + ( pistar - pi );

    // Exogenous domestic AR(1)s (with innovations)
    rn = rho_rn*rn(-1) + e_rn;
    rp = rho_rp*rp(-1) + e_rp;

    // Foreign blocks pinned to zero (no shocks)
    istar  = 0*istar(-1);
    pistar = 0*pistar(-1);

    // ---------------- Measurement equations ----------------
    obs_ygap = x;    // output gap (HP filtered real GDP in logs)
    obs_infl = pi;   // quarterly inflation
    obs_rate = i;    // annualized policy rate
    obs_dep  = ds;   // annualized nominal depreciation

end;





// -------------------- Observables --------------------
varobs obs_ygap obs_infl obs_rate obs_dep;

// -------------------- Steady state -------------------
steady; check;

// =====================================================================
//  ESTIMATION BLOCK
// =====================================================================

estimated_params;

    // Persistence (Beta)
    rho_i,    beta_pdf, 0.50, 0.20;
    rho_rn,   beta_pdf, 0.80, 0.10;
    rho_rp,   beta_pdf, 0.70, 0.10;

    // Habits, indexation, openness (Beta)
    h,        beta_pdf, 0.60, 0.15;
    iota,     beta_pdf, 0.30, 0.15;
    alpha,    beta_pdf, 0.40, 0.20;

    // Taylor rule (Normal, centered around standard values)
    phi_pi,   normal_pdf, 1.50, 0.25;
    phi_x,    normal_pdf, 0.50, 0.25;

    // Shock standard deviations (Inverse-Gamma)
    stderr e_i,   inv_gamma_pdf, 0.10, 2;
    stderr e_cp,  inv_gamma_pdf, 0.10, 2;
    stderr e_rn,  inv_gamma_pdf, 0.10, 2;
    stderr e_rp,  inv_gamma_pdf, 0.10, 2;

end;

// -------------------- Estimation options --------------------
estimation( 
    datafile = 'Romania.xlsx',     // your decimal data
    first_obs = 1,
    mode_compute = 6,                // optimization
    mh_replic = 0,                   // only mode first
    smoother
    //nograph, nodisplay
);

 shock_decomposition;
 stoch_simul(order=1,irf=20) x pi i ds;