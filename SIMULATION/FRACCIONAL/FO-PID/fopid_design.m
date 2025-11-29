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

%% Ajuste con ga

kp_theta=4.75;
ki_theta=1.17;
kd_theta= 1.66;

lambda_theta=0.5395;
mu_theta= 1.1591;


kp_alpha=35;
ki_alpha=1.5638;
kd_alpha=5;

mu_alpha=1.1;
lambda_alpha=0.99;                          

 
%% Comprobación del ajuste
% 
% pid_alpha = pid(kp_alpha,ki_alpha,kd_alpha);
% G_alpha_feed=feedback(pid_alpha*G_alpha,1);
% figure;
% step(G_alpha_feed);
% 
% pid_theta = pid(kp_theta,ki_theta,kd_theta);
% G_theta_feed=feedback(pid_theta*G_theta,1);
% figure;
% step(G_theta_feed);