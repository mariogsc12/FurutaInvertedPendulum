clear all; clc;

%% Se cargan las ecuaciones del modelo
qube2_rotpen_eqns;

sys = ss(A,B,C,D);

%% LQR

Qlqr = diag([1.9304    5.4014    0.1019    0.1062]);
Rlqr=1;

[Klqr, ricatti, poles] = lqr(sys,Qlqr,Rlqr,0);






