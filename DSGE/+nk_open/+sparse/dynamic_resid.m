function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = nk_open.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(9, 1);
    residual(1) = (y(10)) - (y(19)-(1-params(4))/params(2)*(y(12)-y(20)-y(13))+params(6)*y(14));
    residual(2) = (y(11)) - (y(20)*params(12)+params(13)*y(2)+params(14)*(y(10)-params(6)*y(14)));
    residual(3) = (y(12)) - (params(9)*y(3)+(1-params(9))*(y(11)*params(7)+y(10)*params(8))+x(1));
    residual(4) = (y(14)) - (y(23)-(y(12)-y(16)));
    residual(5) = (y(14)-y(5)) - (y(15)-y(11));
    residual(6) = (y(13)) - (params(10)*y(4));
    residual(7) = (y(16)) - (params(11)*y(7));
residual(8) = y(17);
residual(9) = y(18);
end
