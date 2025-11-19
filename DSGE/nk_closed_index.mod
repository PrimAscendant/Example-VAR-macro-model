// =====================================================================
// Closed-Economy New Keynesian model (quarterly, linearized)
// Adds: habits in consumption (h) and price indexation (iota)
// IRFs only to a monetary policy shock (e_i)
// =====================================================================

var
    x      // output gap
    pi     // inflation
    i      // policy rate
    rn     // natural real rate
;

varexo
    e_i    // monetary policy shock
    e_cp   // cost-push shock
    e_rn   // unused here; natural-rate shock
;

// ---------------- Parameters (standard + habits/indexation) ----------------
parameters beta sigma theta phi_pi phi_x rho_i rho_rn
           h iota kappa_hat b_f b_b;

// Preferences / pricing
beta  = 0.99;   // discount factor
sigma = 1.0;    // inverse IES
theta = 0.5;   // Calvo stickiness

// Habits and price indexation
h     = 0.60;   // degree of external habits (0..1)
iota  = 0.30;   // degree of price indexation (0..1)

// NKPC coefficients under indexation
b_f       = beta / (1 + beta*iota);
b_b       = iota / (1 + beta*iota);
kappa_hat = ((1 - theta)*(1 - beta*theta)/theta) / (1 + beta*iota);

// Taylor rule
phi_pi = 1.5;   // >1 for determinacy
phi_x  = 0.5;
rho_i  = 0.50;  // interest-rate smoothing

// Natural rate persistence
rho_rn = 0.80;

// ------------------------- Model ------------------------------
model(linear);

    // IS curve with habits
    x = x(+1) - ((1 - h)/sigma)*( i - pi(+1) - rn );

    // NK Phillips Curve with indexation
    pi = b_f*pi(+1) + b_b*pi(-1) + kappa_hat*x + e_cp;

    // Monetary policy rule (Taylor with smoothing)
    i = rho_i*i(-1) + (1 - rho_i)*( phi_pi*pi + phi_x*x ) + e_i;

    // Natural real rate (latent; its shock set to zero)
    rn = rho_rn*rn(-1) + e_rn;
end;

// ---------------------- Shocks & IRFs -------------------------
shocks;
    var e_i = (1)^2;  
end;

// Steady state & simulation (IRFs to e_i only)
steady;
check;
stoch_simul(order=1, irf=20) x pi i;
