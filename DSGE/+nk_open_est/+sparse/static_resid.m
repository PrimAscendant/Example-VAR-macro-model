function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = nk_open_est.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(13, 1);
    residual(1) = (y(1)) - (y(1)-(1-params(4))/params(2)*(y(3)-y(2)-y(4))+params(6)*y(5));
    residual(2) = (y(2)) - (y(2)*params(12)+y(2)*params(13)+params(14)*(y(1)-params(6)*y(5))+x(2));
    residual(3) = (y(3)) - (y(3)*params(9)+(1-params(9))*(y(2)*params(7)+y(1)*params(8))+x(1));
    residual(4) = (y(5)) - (y(5)-(y(3)-y(7)));
    residual(5) = (0) - (y(6)-y(2));
    residual(6) = (y(4)) - (y(4)*params(10)+x(3));
    residual(7) = (y(7)) - (y(7)*params(11)+x(4));
residual(8) = y(8);
residual(9) = y(9);
    residual(10) = (y(10)) - (y(1));
    residual(11) = (y(11)) - (y(2));
    residual(12) = (y(12)) - (y(3));
    residual(13) = (y(13)) - (y(6));
end
