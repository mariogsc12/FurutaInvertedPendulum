clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0];
D=0;
sys = ss(A,B,C,D);
sys_kf = ss(A,B,[1 0 0 0; 0 1 0 0],[0;0]);

%% FO-LQI Controller
            
Q = diag([107.23 2.89 0.01 0.29 222.18]);
lambda= 0.9898 ;
mu1=0.92 ;    
mu2=0.94 ;

R=5;
[K_tot_folqi, ricatti, poles1] = lqi(sys,Q,R,0);
Kfolqi=K_tot_folqi(1:4);
Ki_folqi=-K_tot_folqi(5);

%% LQI Controller

Qlqi = diag([15.17 5.29 1.48 1.98 203.2]);
Rlqi=5;

[Klqi, ricatti, poles1] = lqi(sys,Qlqi,Rlqi,0);
K=Klqi(1:4);
Ki=-Klqi(5);


A_aug=[A zeros(4,1);zeros(1,5)];
B_aug=[B;0];



