clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0];
D=0;
sys = ss(A,B,C,D);
%% LQR Controller
% algoritmos geneticos Q = diag([70 91 7 36]); R=0.1;
% algoritmos geneticos2 Q=diag([1.9304 5.4014 0.1019 0.1062])

Q=diag([1.9304 5.4014 0.1019 0.1062]);
R=1;

[Klqr, ricatti, closed_loop_poles] = lqr(sys,Q,R,0);




