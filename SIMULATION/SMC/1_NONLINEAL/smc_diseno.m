clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;

% SMC               
lambda1 = 0.2054;
lambda2 = 499.7957;
k1 =  0.9458;
k2 = 0.8750;
phi1 =  0.4067;
phi2 = 0.6452;
alpha1= 0.9995;

% FOSMC
lambda1_fo=224.3005;   
lambda2_fo=78.0351;   
k1_fo=26.4445;   
k2_fo=13.3775;    
phi1_fo=3.4649;    
phi2_fo=0.9400;    
alpha=0.0231;          