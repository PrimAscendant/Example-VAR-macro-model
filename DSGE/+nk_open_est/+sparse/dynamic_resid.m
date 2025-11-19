function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = nk_open_est.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(13, 1);
    residual(1) = (y(14)) - (y(27)-(1-params(4))/params(2)*(y(16)-y(28)-y(17))+params(6)*y(18));
    residual(2) = (y(15)) - (y(28)*params(12)+params(13)*y(2)+params(14)*(y(14)-params(6)*y(18))+x(2));
    residual(3) = (y(16)) - (params(9)*y(3)+(1-params(9))*(y(15)*params(7)+y(14)*params(8))+x(1));
    residual(4) = (y(18)) - (y(31)-(y(16)-y(20)));
    residual(5) = (y(18)-y(5)) - (y(19)-y(15));
    residual(6) = (y(17)) - (params(10)*y(4)+x(3));
    residual(7) = (y(20)) - (params(11)*y(7)+x(4));
residual(8) = y(21);
residual(9) = y(22);
    residual(10) = (y(23)) - (y(14));
    residual(11) = (y(24)) - (y(15));
    residual(12) = (y(25)) - (y(16));
    residual(13) = (y(26)) - (y(19));
end
