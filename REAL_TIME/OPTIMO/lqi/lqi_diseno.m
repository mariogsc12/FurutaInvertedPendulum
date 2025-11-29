clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0];
D=0;
sys = ss(A,B,C,D);

%% LQI Controller

Q = diag([15.17 5.29 1.48 1.98 203.2]);
R=5;

[Klqi, ricatti, closed_loop_poles] = lqi(sys,Q,R,0);
K=Klqi(1:4);
Ki=-Klqi(5);

%% Filtro de kalman
C=[1 0 0 0; 0 1 0 0];
D=[0;0];
sys = ss(A,B,C,D);

Qn=1; Rn=0.0001;
[sys_est,LKalman,P]=kalman(sys,Qn,Rn);
%% Observador 10 veces más rapido
observer_poles=real(closed_loop_poles)*10 + imag(closed_loop_poles);
L=place(A',C',observer_poles(2:5));L=L';

%% AJUSTE CON EXTREEMUM SEEKING

%% ajuste de la ponderación de la integral
% Q = diag([9.718 1 0.314 0.59 10]); R=5; --> J=34.92
% Q = diag([9.718 1 0.314 0.59 20]); R=5; --> J=30.39
% Q = diag([9.718 1 0.314 0.59 50]); R=5; --> J=26.92
% Q = diag([9.718 1 0.314 0.59 60]); R=5; --> J=28.69

%% ajuste de la ponderación de theta
% Q = diag([5 1 0.314 0.59 50]); R=5; --> J=26.92
% Q = diag([15 1 0.314 0.59 50]); R=5; --> J=28.48
% Q = diag([30 1 0.314 0.59 50]); R=5; --> J=30 (mal swing up)

%% ajuste de la ponderación de alpha
% Q = diag([5 1 0.314 0.59 50]); R=5; --> J=26.92
% Q = diag([5 0.5 0.314 0.59 50]); R=5; --> J=26
% Q = diag([5 0.1 0.314 0.59 50]); R=5; --> mal swing up
% Q = diag([5 5 0.314 0.59 50]); R=5; --> J=30 (mejora el swing)
% Q = diag([5 2 0.314 0.59 50]); R=5; --> J=33 (swing up mucho mejor)

%% ajuste de la ponderación de theta_dot
% Q = diag([5 2 0.314 0.59 50]); R=5; --> J=33
% Q = diag([5 2 0.5 0.59 50]); R=5; --> no swing
% Q = diag([5 2 0.1 0.59 50]); R=5; --> no swing

%% ajuste de la ponderación de alpha_dot
% Q = diag([5 2 0.314 0.59 50]); R=5; --> J=33
% Q = diag([5 2 0.314 1 50]); R=5; --> J=24
% Q = diag([5 2 0.314 2 50]); R=5; --> J=25.49

%% AJUSTE DE R (FINAL)
% Q = diag([5 2 0.314 1 50]); R=5; --> J=24
% Q = diag([5 2 0.314 1 50]); R=3; --> J=24.8
% Q = diag([5 2 0.314 1 50]); R=10; --> J=27