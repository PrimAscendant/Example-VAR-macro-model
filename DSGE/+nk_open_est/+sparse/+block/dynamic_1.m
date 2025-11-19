function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(17)=params(10)*y(4)+x(3);
  y(20)=params(11)*y(7)+x(4);
  y(21)=0;
  y(22)=0;
end
