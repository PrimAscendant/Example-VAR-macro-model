function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(4, 1);
  residual(1)=(y(12))-(params(9)*y(3)+(1-params(9))*(y(11)*params(7)+y(10)*params(8))+x(1));
  residual(2)=(y(11))-(y(20)*params(12)+params(13)*y(2)+params(14)*(y(10)-params(6)*y(14)));
  residual(3)=(y(14))-(y(23)-(y(12)-y(16)));
  residual(4)=(y(10))-(y(19)-(1-params(4))/params(2)*(y(12)-y(20)-y(13))+params(6)*y(14));
if nargout > 3
    g1_v = NaN(17, 1);
g1_v(1)=(-params(9));
g1_v(2)=(-params(13));
g1_v(3)=1;
g1_v(4)=1;
g1_v(5)=(1-params(4))/params(2);
g1_v(6)=(-((1-params(9))*params(7)));
g1_v(7)=1;
g1_v(8)=(-(params(14)*(-params(6))));
g1_v(9)=1;
g1_v(10)=(-params(6));
g1_v(11)=(-((1-params(9))*params(8)));
g1_v(12)=(-params(14));
g1_v(13)=1;
g1_v(14)=(-params(12));
g1_v(15)=(-((1-params(4))/params(2)));
g1_v(16)=(-1);
g1_v(17)=(-1);
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 4, 12);
end
end
