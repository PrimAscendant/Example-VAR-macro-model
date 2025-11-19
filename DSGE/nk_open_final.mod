// =====================================================================
// Small-Open-Economy New Keynesian model (quarterly, linearized)
// Adds: habits (h), price indexation (iota), and openness (alpha)
// IRFs only to a monetary policy shock (e_i)
// =====================================================================

var
    x      // output gap
    pi     // domestic inflation
    i      // policy rate
    rn     // natural real rate
    q      // real exchange rate (↑ = real depreciation)
    ds     // nominal depreciation Δs = s - s(-1)
    rp     // risk premium (latent, AR(1))
    istar  // foreign interest rate (kept at 0)
    pistar // foreign inflation (kept at 0)
;

varexo
    e_i;   // monetary policy shock

// ---------------- Parameters ----------------
parameters beta sigma theta h iota alpha
           phi_pi phi_x rho_i rho_rn rho_rp
           b_f b_b kappa_hat;

// Preferences / pricing
beta  = 0.99;
sigma = 1.0;
theta = 0.5;

// Habits, indexation, openness
h     = 0.4573;    // habits (0..1)
iota  = 0.1392;    // price indexation (0..1)
alpha = 0.0856;    // openness (0 closed, 1 very open)

// Policy and persistence
phi_pi = 1.6757;
phi_x  = 0.5495;
rho_i  = 0.5814; 
rho_rn = 0.8239;
rho_rp = 0.8037;

// Derived NKPC parameters
b_f       = beta / (1 + beta*iota);
b_b       = iota / (1 + beta*iota);
kappa_hat = ((1 - theta)*(1 - beta*theta)/theta) / (1 + beta*iota);

// ------------------------- Model ------------------------------
model(linear);

    // IS curve (habits + openness)
    x = x(+1) - ((1 - h)/sigma)*( i - pi(+1) - rn ) + alpha*q;

    // NKPC with indexation and openness
    pi = b_f*pi(+1) + b_b*pi(-1) + kappa_hat*( x - alpha*q );

    // Monetary policy rule (Taylor with smoothing)
    i = rho_i*i(-1) + (1 - rho_i)*( phi_pi*pi + phi_x*x ) + e_i;

    // UIP for the real exchange rate
    q = q(+1) - ( i - istar - rp );

    // Accounting in differences: Δq = Δs + (π* − π)
    q - q(-1) = ds + ( pistar - pi );

    // Latent real and premium processes (no shocks here)
    rn = rho_rn*rn(-1);
    rp = rho_rp*rp(-1);

    // Foreign blocks fixed at zero (for simplicity)
    istar  = 0*istar(-1);
    pistar = 0*pistar(-1);

end;

// ---------------------- Shocks & IRFs -------------------------
shocks;
    var e_i = (1)^2;   
end;

// Steady state & simulation (IRFs to e_i only)
steady;
check;
stoch_simul(order=1, irf=20) x pi i ds;
