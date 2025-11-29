
clc
clear 

%system matrices for linear state space model: continuous time
%These matrices are used for the plant: linear model block
Ac =[0 0 1.0000 0;0 0 0 1.0000;0 55.1525 -4.4462 -0.1816; 0 168.5810 -4.3945 -0.551];
Bc = [0;0;18.3728;18.3728];
Cc = [1 0 0 0;0 1 0 0];

% Discrete time state space model to be used with linear MPC block
dt = 0.1; %sampling time
sys = ss(Ac,Bc,Cc,0); %there is no D matrix, so set it as 0
ds = c2d(sys,dt);
A = ds.a; B = ds.b; C = ds.c; %discrete time system matrices

run qube2_rotpen_param.m;