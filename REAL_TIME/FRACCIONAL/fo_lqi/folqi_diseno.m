clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;
C=[1 0 0 0];
D=0;
sys = ss(A,B,C,D);
sys_kf = ss(A,B,[1 0 0 0; 0 1 0 0],[0;0]);

%% FO-LQI Controller

Q = diag([11.8454 5.0580 1.5084 0 217.1762]);
lambda=0.9892;
mu1=1.1156;%1.0076;
mu2=1.0811;% 1.1384;

%AJUSTE MANUAL --> Q = diag([15 5 1.5 2 200]);
% GA --> Q=diag([1.1 1 0.15 0.20 211]) lambda=0.96
R=5;

[Klqi, ricatti, closed_loop_poles] = lqi(sys,Q,R,0);
K=Klqi(1:4);
Ki=-Klqi(5);


%% Resultados ga
% 7.1197 14.9347 1.0466 0.6917 3.7208 1.1211 1.0582 1.0837
% 2.5722 12.7426 0.01 0.2933 222.1799 0.9892 1.0076 1.1384


%% AJUSTE 

% Q = diag([8 5 1 2 9]); R=5; lambda=0.98 --> J=37
% Q = diag([15 5 1 2 20]); R=5; lambda=0.98; --> J=35
% Q = diag([15 5 1 2 100]); R=3; lambda=0.98; --> J=25
% Q = diag([35 5 1 2 100]); R=3; lambda=0.98; --> J=27
% Q = diag([10 5 1 2 200]); R=1; lambda=0.98; --> J=22

% Q = diag([10 5 1 2 200]); R=1; lambda=0.9; --> J=21 (swing up TOOP)
% Q = diag([10 5 1 2 200]); R=1; lambda=0.8; --> J=31 
% Q = diag([10 5 1 2 200]); R=0.5; lambda=0.92; --> J=23

% Q = diag([10 5 0.5 2 200]); R=1; lambda=0.9; --> J=26
% Q = diag([10 5 3 1 300]); R=1; lambda=0.9; --> J=28
% Q = diag([15 5 3 10 300]); R=1; lambda=0.9; --> J=28
% Q = diag([10 5 0.5 0.3 300]); R=1; lambda=0.9; --> J=26