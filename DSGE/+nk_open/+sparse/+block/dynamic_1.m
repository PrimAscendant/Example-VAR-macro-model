function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(13)=params(10)*y(4);
  y(16)=params(11)*y(7);
  y(17)=0;
  y(18)=0;
end
