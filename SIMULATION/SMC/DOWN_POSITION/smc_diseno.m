clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;

% SMC - THETA
lambda1 = 4.4456;
K=8.2615;
W=0.0001;

% FO_SMC - THETA
% lambda1_fo = 4.0798;
% K_fo = 8.5686;
% W_fo = 0.001;
% mu = 1.2207 ;    

lambda1_fo = 4.4456;
K_fo = 8.2615;
W_fo = 0.0001;
mu = 1.07 ;    