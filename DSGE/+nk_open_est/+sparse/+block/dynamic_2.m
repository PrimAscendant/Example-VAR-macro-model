function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(4, 1);
  residual(1)=(y(16))-(params(9)*y(3)+(1-params(9))*(y(15)*params(7)+y(14)*params(8))+x(1));
  residual(2)=(y(15))-(y(28)*params(12)+params(13)*y(2)+params(14)*(y(14)-params(6)*y(18))+x(2));
  residual(3)=(y(18))-(y(31)-(y(16)-y(20)));
  residual(4)=(y(14))-(y(27)-(1-params(4))/params(2)*(y(16)-y(28)-y(17))+params(6)*y(18));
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
