clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0];
D=0;
sys = ss(A,B,C,D);
alpha0=pi;


%% LQI Controller

Qlqi = diag([15.17 5.29 1.48 1.98 203.2]);
Rlqi=5;

[Klqi, ricatti, poles1] = lqi(sys,Qlqi,Rlqi,0);
K=Klqi(1:4);
Ki=-Klqi(5);


A_aug=[A zeros(4,1);zeros(1,5)];
B_aug=[B;0];


