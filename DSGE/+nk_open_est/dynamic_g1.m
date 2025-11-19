function g1 = dynamic_g1(T, y, x, params, steady_state, it_, T_flag)
% function g1 = dynamic_g1(T, y, x, params, steady_state, it_, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double   vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double   vector of endogenous variables in the order stored
%                                                     in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double   matrix of exogenous variables (in declaration order)
%                                                     for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double   vector of steady state values
%   params        [M_.param_nbr by 1]        double   vector of parameter values in declaration order
%   it_           scalar                     double   time period for exogenous variables for which
%                                                     to evaluate the model
%   T_flag        boolean                    boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   g1
%

if T_flag
    T = nk_open_est.dynamic_g1_tt(T, y, x, params, steady_state, it_);
end
g1 = zeros(13, 25);
g1(1,6)=1;
g1(1,19)=(-1);
g1(1,20)=(-((1-params(4))/params(2)));
g1(1,8)=(1-params(4))/params(2);
g1(1,9)=(-((1-params(4))/params(2)));
g1(1,10)=(-params(6));
g1(2,6)=(-params(14));
g1(2,1)=(-params(13));
g1(2,7)=1;
g1(2,20)=(-params(12));
g1(2,10)=(-(params(14)*(-params(6))));
g1(2,23)=(-1);
g1(3,6)=(-((1-params(9))*params(8)));
g1(3,7)=(-((1-params(9))*params(7)));
g1(3,2)=(-params(9));
g1(3,8)=1;
g1(3,22)=(-1);
g1(4,8)=1;
g1(4,10)=1;
g1(4,21)=(-1);
g1(4,12)=(-1);
g1(5,7)=1;
g1(5,4)=(-1);
g1(5,10)=1;
g1(5,11)=(-1);
g1(6,3)=(-params(10));
g1(6,9)=1;
g1(6,24)=(-1);
g1(7,5)=(-params(11));
g1(7,12)=1;
g1(7,25)=(-1);
g1(8,13)=1;
g1(9,14)=1;
g1(10,6)=(-1);
g1(10,15)=1;
g1(11,7)=(-1);
g1(11,16)=1;
g1(12,8)=(-1);
g1(12,17)=1;
g1(13,11)=(-1);
g1(13,18)=1;

end
