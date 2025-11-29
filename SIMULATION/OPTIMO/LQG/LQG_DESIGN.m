clear all; clc;
%% Load model equations and parameters
qube2_rotpen_eqns;

C=[1 0 0 0;
   0 1 0 0];
D=[0;0];
sys = ss(A,B,C,D);
alpha0=pi;

%% LQR

% GA1 -- Q=[0.9718 0 0.0314 0.0592]; J=7.9953
% Ga2 -- Q=[0.5100 0.0100 0.0100 0.0230]; J=7.7649

Qlqr = diag([9.718 5 0.314 0.59]);
Rlqr=1;

[Klqr, ricatti, poles2] = lqr(sys,Qlqr,Rlqr,0);

%% LQI Controller

C2=[1 0 0 0];
D2=0;
sys2 = ss(A,B,C2,D2);

Qlqi = diag([15 5 1.5 2 200]);
Rlqi=3;

[Klqi, ricatti, poles1] = lqi(sys2,Qlqi,Rlqi,0);
K=Klqi(1:4);
Ki=-Klqi(5);


%% LQE -- KALMAN FILTER

% Qest=1;     % Covarianza de ruido del proceso
% Rest=0.001; % Covarizanda del ruido medido
% 
% [sys_est,L,P]=kalman(sys,Qest,Rest);

w = 1*eye(4); % Covarianza del ruido del proceso 
v = 0.001*eye(2) ; % Covarianza del ruido de la medición 

[Kf,P,E] = lqe(A,w,C,w,v);

%% DISEÑO DE OBSERVADOR 

% Observador
polos_cont=eig(A-B*Klqr);
polos_obs=10*real(polos_cont)+imag(polos_cont)*1i;
Lcomplet=place(A',C',polos_obs)';

%% 
% figure; bode(ss(A-L*C,B,C,D));
% disp(eig(A-L*C));
% figure; bode(ss(A-Lcomplet*C,B,C,D));
% disp(eig(A-Lcomplet*C))