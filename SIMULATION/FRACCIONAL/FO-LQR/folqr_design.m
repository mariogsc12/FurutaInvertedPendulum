clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;

Af=[0 1 0 0 0 0 0 0;
   0 0 1 0 0 0 0 0;
   0 0 0 1 0 0 0 0;
   0 0 -br*Jp/Jt 0 mp^2*l^2*r*g/Jt 0 -mp*l*r*bp/Jt 0;
   0 0 0 0 0 1 0 0;
   0 0 0 0 0 0 1 0;
   0 0 0 0 0 0 0 1;
   0 0 -mp*l*r*br/Jt 0 (Jr+mp*r^2)*mp*g*l/Jt 0  -(Jr+mp*r^2)*bp/Jt 0];

Bf=[0;0;0;Jp/Jt;0;0;0;mp*l*r/Jt];

Af(4,3) = Af(4,3) - km*km/Rm*Bf(4);
Af(8,3) = Af(8,3) - km*km/Rm*Bf(8);
Bf = km * Bf / Rm;

Cf=[1 0 0 0 0 0 0 0];

Df=[0];

sysf = ss(Af,Bf,Cf,Df);



%% FO-LQR

% GA1 -- Q=[0.9718 0 0.0314 0.0592]; J=7.9953
% Ga2 -- Q=[0.5100 0.0100 0.0100 0.0230]; J=7.7649

Qfolqr = diag([1.9304  0  0.5  0  1000  0  0.1062 0]);
Rfolqr=100;

[Kfolqr, fo_ricatti, fo_poles] = lqr(sysf,Qfolqr,Rfolqr,0);

%% LQR

Qlqr = diag([1.9304    5.4014    0.1019    0.1062]);
Rlqr=3;

sys=ss(A,B,C,D);

[Klqr, ricatti, poles] = lqr(sys,Qlqr,Rlqr,0);


