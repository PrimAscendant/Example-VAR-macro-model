// =====================================================================
// Closed-Economy New Keynesian model (quarterly, linearized)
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
    e_rn   // natural-rate shock
;

// ---------------- Parameters (simple, standard) ----------------
parameters beta sigma theta kappa phi_pi phi_x rho_i rho_rn;

beta  = 0.99;   // discount factor
sigma = 1.0;    // inverse IES
theta = 0.5;   // Calvo stickiness, 0..1

// NKPC slope (closed economy, no indexation, no habits):
kappa = (1 - theta) * (1 - beta*theta) / theta;

// Taylor rule
phi_pi = 1.5;   // >1 for determinacy
phi_x  = 0.5;
rho_i  = 0.50;  // interest-rate smoothing

// Natural rate persistence
rho_rn = 0.80;

// ------------------------- Model ------------------------------
model(linear);
    // IS curve (no habits)
    x  = x(+1) - (1/sigma) * ( i - pi(+1) - rn );

    // NK Phillips Curve (no indexation)
    pi = beta*pi(+1) + kappa * x + e_cp;

    // Monetary policy rule (Taylor with smoothing)
    i  = rho_i*i(-1) + (1 - rho_i)*( phi_pi*pi + phi_x*x ) + e_i;

    // Natural real rate (latent; its shock set to zero below)
    rn = rho_rn*rn(-1)+ e_rn;
end;

// ---------------------- Shocks & IRFs -------------------------
shocks;
    var e_i = (1)^2;   // monetary policy innovation
end;

// Steady state & simulation
steady;
stoch_simul(order=1, irf=20) x pi i;
