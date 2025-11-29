%% DISEÑO DE MPC PARA PÉNDULO INVERTIDO (ESPACIO DE ESTADOS LINEALIZADO)

clear; close all; clc;

run("qube2_rotpen_param.m");   
theta_0=0; % Ángulo inicial del péndulo
alpha_0=0;

%% Espacio de estados lineal simulador

qube2_rotpen_param;
qube2_rotpen_eqns;
sys=ss(A,B,C,D);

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
Ts=0.002; % Tiempo de muestreo
PredictionHorizon = 250;
ControlHorizon = 50;
mpcobj = mpc(sys,Ts,PredictionHorizon,ControlHorizon);

mpcobj.MV.Min = -10;
mpcobj.MV.Max = 10;
%mpcobj.OutputVariables(1).Min=-1.57;
%mpcobj.OutputVariables(1).Max=1.57;
mpcobj.MV.ScaleFactor = 3; % Funciona entre 1-5 (mejor 3)
mpcobj.Weights.MVRate = 3; % Funciona entre 0.1 - 5 (al aumentar aumenta el error) (mejor 3)
mpcobj.Weights.OutputVariables = [65 100 1 80];
% theta se puede cambiar (siempre menor que alpha_dot) (ideal 65)
% alpha se puede aumentar (no hay grandes cambios)
% thta_dot entre 0 y 1
% alpha_dot entre 100 y 80 (cuanto más grande mejora perturbaciones) 


