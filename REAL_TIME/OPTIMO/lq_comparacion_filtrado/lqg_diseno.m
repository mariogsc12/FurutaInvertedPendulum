clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0;0 1 0 0];
D=[0;0];
sys = ss(A,B,C,D);
%% LQR Controller

Q=diag([1.9304 5.4014 0.1019 0.1062]);
R=1;

[Klqr, ricatti, closed_loop_poles] = lqr(sys,Q,R,0);

%% Filtro de kalman
Qn=5; Rn=0.0001;
[sys_est,LKalman,P]=kalman(sys,Qn,Rn);

%% Observador 10 veces más rapido
observer_poles=real(closed_loop_poles)*10 + imag(closed_loop_poles);
L=place(A',C',observer_poles);L=L';