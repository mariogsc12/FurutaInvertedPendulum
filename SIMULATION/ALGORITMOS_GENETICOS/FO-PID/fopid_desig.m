clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0];
D=0;
sys = ss(A,B,C,D);

num_theta = [18.37 6.9 -2096];  
den_theta = [1 5.001 -166.9 -507.2 0]; 
num_alpha = [18.16 0 0];  
den_alpha = [1 5.001 -166.9 -507.2 0];  

G_alpha = tf(num_alpha, den_alpha);  
G_theta = tf(num_theta, den_theta);  

G_theta_down = tf([18.37 2.504 760.4],[1 4.762 96.51 184 0]);
G_alpha_down = tf([-18.16 0 0],[1 4.762 96.51 184 0]);

%% FO-PID (fpid_optim)

kp_theta=69.9982;
kd_theta=19.9999;
ki_theta=3.3007;
mu_theta=1;
lambda_theta=0.5482;

%% Ajuste con ga

kp_theta=0.98;
kd_theta=0.52;
ki_theta=1.1;
mu_theta=0.96;
lambda_theta=0.97;

kp_alpha=45.51;
kd_alpha=2.63;
ki_alpha=0.48;
mu_alpha=0.97;
lambda_alpha=0.98;

%% RESULTADOS ADRIAN
% GA
% kp_alpha=40.5701;
% ki_alpha=0.4158;
% kd_alpha=2.7800;
% lambda_alpha=0.6624 ;
% mu_alpha=1.0328;
% 
% 
% kp_theta=10.0549;
% ki_theta=2.8109;
% kd_theta=2.3428;
% lambda_theta=0.1131;
% mu_theta=1.0388;


%% DOWN

% kp_theta=19.9872;
% ki_theta=0.31783;
% kd_theta=4.9998;
% lambda_theta=0.58607;
% mu_theta=1;

