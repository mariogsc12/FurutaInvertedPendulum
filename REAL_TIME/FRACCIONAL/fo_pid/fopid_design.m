clear all; clc;
%% Load parameters
qube2_rotpen_param;

%% FO - PID parameters (No puestos en bloques de matlab)
kp_theta=5.75;
ki_theta=1.17;
kd_theta=1.66;
lambda_theta=0.5395;
mu_theta=1.1591;

kp_alpha=35.51;
ki_alpha=0.85;
kd_alpha=4.98;
lambda_alpha=0.998;
mu_alpha=1.031;

% 
% kp_theta=1.7856;
% ki_theta=2.1937;
% kd_theta=0.8224;
% lambda_theta=0.9116;
% mu_theta=1.0850;
% 
% kp_alpha=26.9152;
% ki_alpha=4;
% kd_alpha=2.4543;
% lambda_alpha=1.5;
% mu_alpha=0.9868;
