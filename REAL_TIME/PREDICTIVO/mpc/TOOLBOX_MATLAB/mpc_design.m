%% DISEÑO DE MPC PARA PÉNDULO INVERTIDO (ESPACIO DE ESTADOS LINEALIZADO)

clear; close all; clc;

run("qube2_rotpen_param.m");   
theta_0=0; % Ángulo inicial del péndulo
alpha_0=0;

%% Espacio de estados lineal simulador

qube2_rotpen_param;
qube2_rotpen_eqns;


sys=ss(A,B,C,D);
Ts=0.002; % Tiempo de muestreo

sys_dis=c2d(sys,Ts);
%% Diseño del MPC

% Ts=0.01; % Tiempo de muestreo
% PredictionHorizon = 50;
% ControlHorizon = 20;
% mpcobj = mpc(sys,Ts,PredictionHorizon,ControlHorizon);
% %mpcobj.model.Nominal.Y=[0;0]; % Define el punto de trabajo (IMPORTANTE)
% mpcobj.MV.Min = -10;
% mpcobj.MV.Max = 10;
% %mpcobj.OutputVariables(1).Min=-1.57;
% %mpcobj.OutputVariables(1).Max=1.57;
% mpcobj.MV.ScaleFactor = 3; % Funciona entre 1-5
% mpcobj.Weights.MVRate = 1; % Funciona entre 0.1 - 5 (al aumentar aumenta el error)
% mpcobj.Weights.OutputVariables = [65 100 1 80];
% % theta se puede cambiar (siempre menor que alpha_dot) (ideal 65)
% % alpha se puede aumentar (no hay grandes cambios)
% % thta_dot entre 0 y 1
% % alpha_dot entre 100 y 80 (cuanto más grande mejora perturbaciones) 

%% PARA TS=0.002
% GA --> Q=[17.336 44.89 2.7629 35.9657] SF=1.0708 MVRate=4.9945

PredictionHorizon = 330;
ControlHorizon = 10;
mpcobj = mpc(sys_dis,Ts,PredictionHorizon,ControlHorizon);

mpcobj.MV.Min = -10;
mpcobj.MV.Max = 10;
mpcobj.OutputVariables(1).Min=-1.9199;
mpcobj.OutputVariables(1).Max=1.9199;
%mpcobj.OutputVariables(2).Min=-0.1;
%mpcobj.OutputVariables(2).Max=0.1;
mpcobj.MV.ScaleFactor = 20; 
mpcobj.Weights.MVRate = 5; % Ponderación de la energia
mpcobj.Weights.ECR = 1e10; % priority of the constrains

% mpcobj.Weights.OutputVariables = [130 250 10 120];
mpcobj.Weights.OutputVariables = [350 10]; % 300 10

% Añadir ruido blanco 
% NoiseModel = ss([],[],[],1 * [0 0; 0 1]);
% mpcobj.Model.Noise = NoiseModel;

% Añadir perturbación
% disturbance_model=getindist(mpcobj);
% setindist(mpcobj,'model',disturbance_model*10);

%% ALGORITMO GENÉTICO 2
% 19.4877 94.3314 1.0000 381.7193 4.8086
% 11.2527 15.3703 1.0000 352.1822 5.0424
% 18.4732 23.1020 1.6145 367.7405 3.7028



%% VALORES EXPERIMENTALES 4
% theta se puede cambiar (siempre menor que alpha_dot) (ideal 65)
% alpha se puede aumentar (no hay grandes cambios) (ideal 100)
% thta_dot entre 0 y 1
% alpha_dot entre 100 y 80 (cuanto más grande mejora perturbaciones) (ideal
% 80)


