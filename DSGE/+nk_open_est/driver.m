%
% Status : main Dynare file
%
% Warning : this file is generated automatically by Dynare
%           from model file (.mod)

clearvars -global
clear_persistent_variables(fileparts(which('dynare')), false)
tic0 = tic;
% Define global variables.
global M_ options_ oo_ estim_params_ bayestopt_ dataset_ dataset_info estimation_info
options_ = [];
M_.fname = 'nk_open_est';
M_.dynare_version = '6.4';
oo_.dynare_version = '6.4';
options_.dynare_version = '6.4';
%
% Some global variables initialization
%
global_initialization;
M_.exo_names = cell(4,1);
M_.exo_names_tex = cell(4,1);
M_.exo_names_long = cell(4,1);
M_.exo_names(1) = {'e_i'};
M_.exo_names_tex(1) = {'e\_i'};
M_.exo_names_long(1) = {'e_i'};
M_.exo_names(2) = {'e_cp'};
M_.exo_names_tex(2) = {'e\_cp'};
M_.exo_names_long(2) = {'e_cp'};
M_.exo_names(3) = {'e_rn'};
M_.exo_names_tex(3) = {'e\_rn'};
M_.exo_names_long(3) = {'e_rn'};
M_.exo_names(4) = {'e_rp'};
M_.exo_names_tex(4) = {'e\_rp'};
M_.exo_names_long(4) = {'e_rp'};
M_.endo_names = cell(13,1);
M_.endo_names_tex = cell(13,1);
M_.endo_names_long = cell(13,1);
M_.endo_names(1) = {'x'};
M_.endo_names_tex(1) = {'x'};
M_.endo_names_long(1) = {'x'};
M_.endo_names(2) = {'pi'};
M_.endo_names_tex(2) = {'pi'};
M_.endo_names_long(2) = {'pi'};
M_.endo_names(3) = {'i'};
M_.endo_names_tex(3) = {'i'};
M_.endo_names_long(3) = {'i'};
M_.endo_names(4) = {'rn'};
M_.endo_names_tex(4) = {'rn'};
M_.endo_names_long(4) = {'rn'};
M_.endo_names(5) = {'q'};
M_.endo_names_tex(5) = {'q'};
M_.endo_names_long(5) = {'q'};
M_.endo_names(6) = {'ds'};
M_.endo_names_tex(6) = {'ds'};
M_.endo_names_long(6) = {'ds'};
M_.endo_names(7) = {'rp'};
M_.endo_names_tex(7) = {'rp'};
M_.endo_names_long(7) = {'rp'};
M_.endo_names(8) = {'istar'};
M_.endo_names_tex(8) = {'istar'};
M_.endo_names_long(8) = {'istar'};
M_.endo_names(9) = {'pistar'};
M_.endo_names_tex(9) = {'pistar'};
M_.endo_names_long(9) = {'pistar'};
M_.endo_names(10) = {'obs_ygap'};
M_.endo_names_tex(10) = {'obs\_ygap'};
M_.endo_names_long(10) = {'obs_ygap'};
M_.endo_names(11) = {'obs_infl'};
M_.endo_names_tex(11) = {'obs\_infl'};
M_.endo_names_long(11) = {'obs_infl'};
M_.endo_names(12) = {'obs_rate'};
M_.endo_names_tex(12) = {'obs\_rate'};
M_.endo_names_long(12) = {'obs_rate'};
M_.endo_names(13) = {'obs_dep'};
M_.endo_names_tex(13) = {'obs\_dep'};
M_.endo_names_long(13) = {'obs_dep'};
M_.endo_partitions = struct();
M_.param_names = cell(14,1);
M_.param_names_tex = cell(14,1);
M_.param_names_long = cell(14,1);
M_.param_names(1) = {'beta'};
M_.param_names_tex(1) = {'beta'};
M_.param_names_long(1) = {'beta'};
M_.param_names(2) = {'sigma'};
M_.param_names_tex(2) = {'sigma'};
M_.param_names_long(2) = {'sigma'};
M_.param_names(3) = {'theta'};
M_.param_names_tex(3) = {'theta'};
M_.param_names_long(3) = {'theta'};
M_.param_names(4) = {'h'};
M_.param_names_tex(4) = {'h'};
M_.param_names_long(4) = {'h'};
M_.param_names(5) = {'iota'};
M_.param_names_tex(5) = {'iota'};
M_.param_names_long(5) = {'iota'};
M_.param_names(6) = {'alpha'};
M_.param_names_tex(6) = {'alpha'};
M_.param_names_long(6) = {'alpha'};
M_.param_names(7) = {'phi_pi'};
M_.param_names_tex(7) = {'phi\_pi'};
M_.param_names_long(7) = {'phi_pi'};
M_.param_names(8) = {'phi_x'};
M_.param_names_tex(8) = {'phi\_x'};
M_.param_names_long(8) = {'phi_x'};
M_.param_names(9) = {'rho_i'};
M_.param_names_tex(9) = {'rho\_i'};
M_.param_names_long(9) = {'rho_i'};
M_.param_names(10) = {'rho_rn'};
M_.param_names_tex(10) = {'rho\_rn'};
M_.param_names_long(10) = {'rho_rn'};
M_.param_names(11) = {'rho_rp'};
M_.param_names_tex(11) = {'rho\_rp'};
M_.param_names_long(11) = {'rho_rp'};
M_.param_names(12) = {'b_f'};
M_.param_names_tex(12) = {'b\_f'};
M_.param_names_long(12) = {'b_f'};
M_.param_names(13) = {'b_b'};
M_.param_names_tex(13) = {'b\_b'};
M_.param_names_long(13) = {'b_b'};
M_.param_names(14) = {'kappa_hat'};
M_.param_names_tex(14) = {'kappa\_hat'};
M_.param_names_long(14) = {'kappa_hat'};
M_.param_partitions = struct();
M_.exo_det_nbr = 0;
M_.exo_nbr = 4;
M_.endo_nbr = 13;
M_.param_nbr = 14;
M_.orig_endo_nbr = 13;
M_.aux_vars = [];
options_.varobs = cell(4, 1);
options_.varobs(1)  = {'obs_ygap'};
options_.varobs(2)  = {'obs_infl'};
options_.varobs(3)  = {'obs_rate'};
options_.varobs(4)  = {'obs_dep'};
options_.varobs_id = [ 10 11 12 13  ];
M_.Sigma_e = zeros(4, 4);
M_.Correlation_matrix = eye(4, 4);
M_.H = 0;
M_.Correlation_matrix_ME = 1;
M_.sigma_e_is_diagonal = true;
M_.det_shocks = [];
M_.surprise_shocks = [];
M_.learnt_shocks = [];
M_.learnt_endval = [];
M_.heteroskedastic_shocks.Qvalue_orig = [];
M_.heteroskedastic_shocks.Qscale_orig = [];
M_.matched_irfs = {};
M_.matched_irfs_weights = {};
options_.linear = true;
options_.block = false;
options_.bytecode = false;
options_.use_dll = false;
options_.ramsey_policy = false;
options_.discretionary_policy = false;
M_.nonzero_hessian_eqs = [];
M_.hessian_eq_zero = isempty(M_.nonzero_hessian_eqs);
M_.eq_nbr = 13;
M_.ramsey_orig_eq_nbr = 0;
M_.ramsey_orig_endo_nbr = 0;
M_.set_auxiliary_variables = exist(['./+' M_.fname '/set_auxiliary_variables.m'], 'file') == 2;
M_.epilogue_names = {};
M_.epilogue_var_list_ = {};
M_.orig_maximum_endo_lag = 1;
M_.orig_maximum_endo_lead = 1;
M_.orig_maximum_exo_lag = 0;
M_.orig_maximum_exo_lead = 0;
M_.orig_maximum_exo_det_lag = 0;
M_.orig_maximum_exo_det_lead = 0;
M_.orig_maximum_lag = 1;
M_.orig_maximum_lead = 1;
M_.orig_maximum_lag_with_diffs_expanded = 1;
M_.lead_lag_incidence = [
 0 6 19;
 1 7 20;
 2 8 0;
 3 9 0;
 4 10 21;
 0 11 0;
 5 12 0;
 0 13 0;
 0 14 0;
 0 15 0;
 0 16 0;
 0 17 0;
 0 18 0;]';
M_.nstatic = 7;
M_.nfwrd   = 1;
M_.npred   = 3;
M_.nboth   = 2;
M_.nsfwrd   = 3;
M_.nspred   = 5;
M_.ndynamic   = 6;
M_.dynamic_tmp_nbr = [0; 0; 0; 0; ];
M_.equations_tags = {
  1 , 'name' , 'x' ;
  2 , 'name' , 'pi' ;
  3 , 'name' , 'i' ;
  4 , 'name' , 'q' ;
  5 , 'name' , '5' ;
  6 , 'name' , 'rn' ;
  7 , 'name' , 'rp' ;
  8 , 'name' , 'istar' ;
  9 , 'name' , 'pistar' ;
  10 , 'name' , 'obs_ygap' ;
  11 , 'name' , 'obs_infl' ;
  12 , 'name' , 'obs_rate' ;
  13 , 'name' , 'obs_dep' ;
};
M_.mapping.x.eqidx = [1 2 3 10 ];
M_.mapping.pi.eqidx = [1 2 3 5 11 ];
M_.mapping.i.eqidx = [1 3 4 12 ];
M_.mapping.rn.eqidx = [1 6 ];
M_.mapping.q.eqidx = [1 2 4 5 ];
M_.mapping.ds.eqidx = [5 13 ];
M_.mapping.rp.eqidx = [4 7 ];
M_.mapping.istar.eqidx = [8 ];
M_.mapping.pistar.eqidx = [9 ];
M_.mapping.obs_ygap.eqidx = [10 ];
M_.mapping.obs_infl.eqidx = [11 ];
M_.mapping.obs_rate.eqidx = [12 ];
M_.mapping.obs_dep.eqidx = [13 ];
M_.mapping.e_i.eqidx = [3 ];
M_.mapping.e_cp.eqidx = [2 ];
M_.mapping.e_rn.eqidx = [6 ];
M_.mapping.e_rp.eqidx = [7 ];
M_.static_and_dynamic_models_differ = false;
M_.has_external_function = false;
M_.block_structure.time_recursive = false;
M_.block_structure.block(1).Simulation_Type = 1;
M_.block_structure.block(1).endo_nbr = 4;
M_.block_structure.block(1).mfs = 4;
M_.block_structure.block(1).equation = [ 6 7 8 9];
M_.block_structure.block(1).variable = [ 4 7 8 9];
M_.block_structure.block(1).is_linear = true;
M_.block_structure.block(1).NNZDerivatives = 6;
M_.block_structure.block(1).bytecode_jacob_cols_to_sparse = [1 2 5 6 7 8 ];
M_.block_structure.block(2).Simulation_Type = 8;
M_.block_structure.block(2).endo_nbr = 4;
M_.block_structure.block(2).mfs = 4;
M_.block_structure.block(2).equation = [ 3 2 4 1];
M_.block_structure.block(2).variable = [ 3 2 5 1];
M_.block_structure.block(2).is_linear = true;
M_.block_structure.block(2).NNZDerivatives = 17;
M_.block_structure.block(2).bytecode_jacob_cols_to_sparse = [1 2 5 6 7 8 10 11 12 ];
M_.block_structure.block(3).Simulation_Type = 1;
M_.block_structure.block(3).endo_nbr = 1;
M_.block_structure.block(3).mfs = 1;
M_.block_structure.block(3).equation = [ 12];
M_.block_structure.block(3).variable = [ 12];
M_.block_structure.block(3).is_linear = true;
M_.block_structure.block(3).NNZDerivatives = 1;
M_.block_structure.block(3).bytecode_jacob_cols_to_sparse = [2 ];
M_.block_structure.block(4).Simulation_Type = 3;
M_.block_structure.block(4).endo_nbr = 1;
M_.block_structure.block(4).mfs = 1;
M_.block_structure.block(4).equation = [ 5];
M_.block_structure.block(4).variable = [ 6];
M_.block_structure.block(4).is_linear = true;
M_.block_structure.block(4).NNZDerivatives = 1;
M_.block_structure.block(4).bytecode_jacob_cols_to_sparse = [1 ];
M_.block_structure.block(5).Simulation_Type = 1;
M_.block_structure.block(5).endo_nbr = 3;
M_.block_structure.block(5).mfs = 3;
M_.block_structure.block(5).equation = [ 13 11 10];
M_.block_structure.block(5).variable = [ 13 11 10];
M_.block_structure.block(5).is_linear = true;
M_.block_structure.block(5).NNZDerivatives = 3;
M_.block_structure.block(5).bytecode_jacob_cols_to_sparse = [4 5 6 ];
M_.block_structure.block(1).g1_sparse_rowval = int32([]);
M_.block_structure.block(1).g1_sparse_colval = int32([]);
M_.block_structure.block(1).g1_sparse_colptr = int32([]);
M_.block_structure.block(2).g1_sparse_rowval = int32([1 2 1 3 4 1 2 2 3 4 1 2 4 2 4 3 4 ]);
M_.block_structure.block(2).g1_sparse_colval = int32([1 2 5 5 5 6 6 7 7 7 8 8 8 10 10 11 12 ]);
M_.block_structure.block(2).g1_sparse_colptr = int32([1 2 3 3 3 6 8 11 14 14 16 17 18 ]);
M_.block_structure.block(3).g1_sparse_rowval = int32([]);
M_.block_structure.block(3).g1_sparse_colval = int32([]);
M_.block_structure.block(3).g1_sparse_colptr = int32([]);
M_.block_structure.block(4).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(4).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(4).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.block(5).g1_sparse_rowval = int32([]);
M_.block_structure.block(5).g1_sparse_colval = int32([]);
M_.block_structure.block(5).g1_sparse_colptr = int32([]);
M_.block_structure.variable_reordered = [ 4 7 8 9 3 2 5 1 12 6 13 11 10];
M_.block_structure.equation_reordered = [ 6 7 8 9 3 2 4 1 12 5 13 11 10];
M_.block_structure.incidence(1).lead_lag = -1;
M_.block_structure.incidence(1).sparse_IM = [
 2 2;
 3 3;
 5 5;
 6 4;
 7 7;
];
M_.block_structure.incidence(2).lead_lag = 0;
M_.block_structure.incidence(2).sparse_IM = [
 1 1;
 1 3;
 1 4;
 1 5;
 2 1;
 2 2;
 2 5;
 3 1;
 3 2;
 3 3;
 4 3;
 4 5;
 4 7;
 5 2;
 5 5;
 5 6;
 6 4;
 7 7;
 8 8;
 9 9;
 10 1;
 10 10;
 11 2;
 11 11;
 12 3;
 12 12;
 13 6;
 13 13;
];
M_.block_structure.incidence(3).lead_lag = 1;
M_.block_structure.incidence(3).sparse_IM = [
 1 1;
 1 2;
 2 2;
 4 5;
];
M_.block_structure.dyn_tmp_nbr = 0;
M_.state_var = [4 7 3 2 5 ];
M_.maximum_lag = 1;
M_.maximum_lead = 1;
M_.maximum_endo_lag = 1;
M_.maximum_endo_lead = 1;
oo_.steady_state = zeros(13, 1);
M_.maximum_exo_lag = 0;
M_.maximum_exo_lead = 0;
oo_.exo_steady_state = zeros(4, 1);
M_.params = NaN(14, 1);
M_.endo_trends = struct('deflator', cell(13, 1), 'log_deflator', cell(13, 1), 'growth_factor', cell(13, 1), 'log_growth_factor', cell(13, 1));
M_.NNZDerivatives = [41; 0; -1; ];
M_.dynamic_g1_sparse_rowval = int32([2 3 6 5 7 1 2 3 10 2 3 5 11 1 3 4 12 1 6 1 2 4 5 5 13 4 7 8 9 10 11 12 13 1 1 2 4 3 2 6 7 ]);
M_.dynamic_g1_sparse_colval = int32([2 3 4 5 7 14 14 14 14 15 15 15 15 16 16 16 16 17 17 18 18 18 18 19 19 20 20 21 22 23 24 25 26 27 28 28 31 40 41 42 43 ]);
M_.dynamic_g1_sparse_colptr = int32([1 1 2 3 4 5 5 6 6 6 6 6 6 6 10 14 18 20 24 26 28 29 30 31 32 33 34 35 37 37 37 38 38 38 38 38 38 38 38 38 39 40 41 42 ]);
M_.dynamic_g2_sparse_indices = int32([]);
M_.lhs = {
'x'; 
'pi'; 
'i'; 
'q'; 
'q-q(-1)'; 
'rn'; 
'rp'; 
'istar'; 
'pistar'; 
'obs_ygap'; 
'obs_infl'; 
'obs_rate'; 
'obs_dep'; 
};
M_.static_tmp_nbr = [0; 0; 0; 0; ];
M_.block_structure_stat.block(1).Simulation_Type = 3;
M_.block_structure_stat.block(1).endo_nbr = 1;
M_.block_structure_stat.block(1).mfs = 1;
M_.block_structure_stat.block(1).equation = [ 6];
M_.block_structure_stat.block(1).variable = [ 4];
M_.block_structure_stat.block(2).Simulation_Type = 3;
M_.block_structure_stat.block(2).endo_nbr = 1;
M_.block_structure_stat.block(2).mfs = 1;
M_.block_structure_stat.block(2).equation = [ 7];
M_.block_structure_stat.block(2).variable = [ 7];
M_.block_structure_stat.block(3).Simulation_Type = 1;
M_.block_structure_stat.block(3).endo_nbr = 2;
M_.block_structure_stat.block(3).mfs = 2;
M_.block_structure_stat.block(3).equation = [ 8 9];
M_.block_structure_stat.block(3).variable = [ 8 9];
M_.block_structure_stat.block(4).Simulation_Type = 6;
M_.block_structure_stat.block(4).endo_nbr = 4;
M_.block_structure_stat.block(4).mfs = 4;
M_.block_structure_stat.block(4).equation = [ 4 1 2 3];
M_.block_structure_stat.block(4).variable = [ 3 5 1 2];
M_.block_structure_stat.block(5).Simulation_Type = 1;
M_.block_structure_stat.block(5).endo_nbr = 1;
M_.block_structure_stat.block(5).mfs = 1;
M_.block_structure_stat.block(5).equation = [ 12];
M_.block_structure_stat.block(5).variable = [ 12];
M_.block_structure_stat.block(6).Simulation_Type = 3;
M_.block_structure_stat.block(6).endo_nbr = 1;
M_.block_structure_stat.block(6).mfs = 1;
M_.block_structure_stat.block(6).equation = [ 5];
M_.block_structure_stat.block(6).variable = [ 6];
M_.block_structure_stat.block(7).Simulation_Type = 1;
M_.block_structure_stat.block(7).endo_nbr = 3;
M_.block_structure_stat.block(7).mfs = 3;
M_.block_structure_stat.block(7).equation = [ 13 11 10];
M_.block_structure_stat.block(7).variable = [ 13 11 10];
M_.block_structure_stat.variable_reordered = [ 4 7 8 9 3 5 1 2 12 6 13 11 10];
M_.block_structure_stat.equation_reordered = [ 6 7 8 9 4 1 2 3 12 5 13 11 10];
M_.block_structure_stat.incidence.sparse_IM = [
 1 2;
 1 3;
 1 4;
 1 5;
 2 1;
 2 2;
 2 5;
 3 1;
 3 2;
 3 3;
 4 3;
 4 7;
 5 2;
 5 6;
 6 4;
 7 7;
 8 8;
 9 9;
 10 1;
 10 10;
 11 2;
 11 11;
 12 3;
 12 12;
 13 6;
 13 13;
];
M_.block_structure_stat.tmp_nbr = 0;
M_.block_structure_stat.block(1).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(2).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(3).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(3).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(3).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(4).g1_sparse_rowval = int32([1 2 4 2 3 3 4 2 3 4 ]);
M_.block_structure_stat.block(4).g1_sparse_colval = int32([1 1 1 2 2 3 3 4 4 4 ]);
M_.block_structure_stat.block(4).g1_sparse_colptr = int32([1 4 6 8 11 ]);
M_.block_structure_stat.block(5).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(5).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(5).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(6).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(6).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(6).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(7).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(7).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(7).g1_sparse_colptr = int32([]);
M_.static_g1_sparse_rowval = int32([2 3 10 1 2 3 5 11 1 3 4 12 1 6 1 2 5 13 4 7 8 9 10 11 12 13 ]);
M_.static_g1_sparse_colval = int32([1 1 1 2 2 2 2 2 3 3 3 3 4 4 5 5 6 6 7 7 8 9 10 11 12 13 ]);
M_.static_g1_sparse_colptr = int32([1 4 9 13 15 17 19 21 22 23 24 25 26 27 ]);
M_.params(1) = 0.99;
beta = M_.params(1);
M_.params(2) = 1.0;
sigma = M_.params(2);
M_.params(3) = 0.75;
theta = M_.params(3);
M_.params(4) = 0.60;
h = M_.params(4);
M_.params(5) = 0.30;
iota = M_.params(5);
M_.params(6) = 0.40;
alpha = M_.params(6);
M_.params(7) = 1.50;
phi_pi = M_.params(7);
M_.params(8) = 0.50;
phi_x = M_.params(8);
M_.params(9) = 0.50;
rho_i = M_.params(9);
M_.params(10) = 0.80;
rho_rn = M_.params(10);
M_.params(11) = 0.70;
rho_rp = M_.params(11);
M_.params(12) = M_.params(1)/(1+M_.params(1)*M_.params(5));
b_f = M_.params(12);
M_.params(13) = M_.params(5)/(1+M_.params(1)*M_.params(5));
b_b = M_.params(13);
M_.params(14) = (1-M_.params(3))*(1-M_.params(1)*M_.params(3))/M_.params(3)/(1+M_.params(1)*M_.params(5));
kappa_hat = M_.params(14);
steady;
oo_.dr.eigval = check(M_,options_,oo_);
if isempty(estim_params_)
    estim_params_.var_exo = zeros(0, 10);
    estim_params_.var_endo = zeros(0, 10);
    estim_params_.corrx = zeros(0, 11);
    estim_params_.corrn = zeros(0, 11);
    estim_params_.param_vals = zeros(0, 10);
end
if ~isempty(find(estim_params_.param_vals(:,1)==9))
    error('Parameter rho_i has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 9, NaN, (-Inf), Inf, 1, 0.50, 0.20, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==10))
    error('Parameter rho_rn has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 10, NaN, (-Inf), Inf, 1, 0.80, 0.10, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==11))
    error('Parameter rho_rp has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 11, NaN, (-Inf), Inf, 1, 0.70, 0.10, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==4))
    error('Parameter h has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 4, NaN, (-Inf), Inf, 1, 0.60, 0.15, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==5))
    error('Parameter iota has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 5, NaN, (-Inf), Inf, 1, 0.30, 0.15, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==6))
    error('Parameter alpha has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 6, NaN, (-Inf), Inf, 1, 0.40, 0.20, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==7))
    error('Parameter phi_pi has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 7, NaN, (-Inf), Inf, 3, 1.50, 0.25, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==8))
    error('Parameter phi_x has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 8, NaN, (-Inf), Inf, 3, 0.50, 0.25, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==1))
    error('The standard deviation for e_i has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 1, NaN, (-Inf), Inf, 4, 0.10, 2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==2))
    error('The standard deviation for e_cp has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 2, NaN, (-Inf), Inf, 4, 0.10, 2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==3))
    error('The standard deviation for e_rn has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 3, NaN, (-Inf), Inf, 4, 0.10, 2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==4))
    error('The standard deviation for e_rp has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 4, NaN, (-Inf), Inf, 4, 0.10, 2, NaN, NaN, NaN ];
options_.datafile = 'Romania.xlsx';
options_.first_obs = 1;
options_.mh_replic = 0;
options_.mode_compute = 6;
options_.smoother = true;
options_.order = 1;
var_list_ = {};
oo_recursive_=dynare_estimation(var_list_);
var_list_ = {};
oo_ = shock_decomposition(M_,oo_,options_,var_list_,bayestopt_,estim_params_);
options_.irf = 20;
options_.order = 1;
var_list_ = {'x';'pi';'i';'ds'};
[info, oo_, options_, M_] = stoch_simul(M_, options_, oo_, var_list_);


oo_.time = toc(tic0);
disp(['Total computing time : ' dynsec2hms(oo_.time) ]);
if ~exist([M_.dname filesep 'Output'],'dir')
    mkdir(M_.dname,'Output');
end
save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'oo_', 'M_', 'options_');
if exist('estim_params_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'estim_params_', '-append');
end
if exist('bayestopt_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'bayestopt_', '-append');
end
if exist('dataset_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'dataset_', '-append');
end
if exist('estimation_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'estimation_info', '-append');
end
if exist('dataset_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'dataset_info', '-append');
end
if exist('oo_recursive_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'oo_recursive_', '-append');
end
if exist('options_mom_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'nk_open_est_results.mat'], 'options_mom_', '-append');
end
if ~isempty(lastwarn)
  disp('Note: warning(s) encountered in MATLAB/Octave code')
end
