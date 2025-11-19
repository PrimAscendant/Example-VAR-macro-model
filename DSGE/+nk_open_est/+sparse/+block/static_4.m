function [y, T, residual, g1] = static_4(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(4, 1);
  residual(1)=(y(5))-(y(5)-(y(3)-y(7)));
  residual(2)=(y(1))-(y(1)-(1-params(4))/params(2)*(y(3)-y(2)-y(4))+params(6)*y(5));
  residual(3)=(y(2))-(y(2)*params(12)+y(2)*params(13)+params(14)*(y(1)-params(6)*y(5))+x(2));
  residual(4)=(y(3))-(y(3)*params(9)+(1-params(9))*(y(2)*params(7)+y(1)*params(8))+x(1));
if nargout > 3
    g1_v = NaN(10, 1);
g1_v(1)=1;
g1_v(2)=(1-params(4))/params(2);
g1_v(3)=1-params(9);
g1_v(4)=(-params(6));
g1_v(5)=(-(params(14)*(-params(6))));
g1_v(6)=(-params(14));
g1_v(7)=(-((1-params(9))*params(8)));
g1_v(8)=(-((1-params(4))/params(2)));
g1_v(9)=1-(params(12)+params(13));
g1_v(10)=(-((1-params(9))*params(7)));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 4, 4);
end
end
