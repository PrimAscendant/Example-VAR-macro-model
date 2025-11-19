function g1 = static_g1(T, y, x, params, T_flag)
% function g1 = static_g1(T, y, x, params, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T         [#temp variables by 1]  double   vector of temporary terms to be filled by function
%   y         [M_.endo_nbr by 1]      double   vector of endogenous variables in declaration order
%   x         [M_.exo_nbr by 1]       double   vector of exogenous variables in declaration order
%   params    [M_.param_nbr by 1]     double   vector of parameter values in declaration order
%                                              to evaluate the model
%   T_flag    boolean                 boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   g1
%

if T_flag
    T = nk_open_est.static_g1_tt(T, y, x, params);
end
g1 = zeros(13, 13);
g1(1,2)=(-((1-params(4))/params(2)));
g1(1,3)=(1-params(4))/params(2);
g1(1,4)=(-((1-params(4))/params(2)));
g1(1,5)=(-params(6));
g1(2,1)=(-params(14));
g1(2,2)=1-(params(12)+params(13));
g1(2,5)=(-(params(14)*(-params(6))));
g1(3,1)=(-((1-params(9))*params(8)));
g1(3,2)=(-((1-params(9))*params(7)));
g1(3,3)=1-params(9);
g1(4,3)=1;
g1(4,7)=(-1);
g1(5,2)=1;
g1(5,6)=(-1);
g1(6,4)=1-params(10);
g1(7,7)=1-params(11);
g1(8,8)=1;
g1(9,9)=1;
g1(10,1)=(-1);
g1(10,10)=1;
g1(11,2)=(-1);
g1(11,11)=1;
g1(12,3)=(-1);
g1(12,12)=1;
g1(13,6)=(-1);
g1(13,13)=1;

end
