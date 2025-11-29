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

%% DISEÑO DEL REGULADOR

PredictionHorizon = 330;
ControlHorizon = 10;
mpcobj = mpc(sys_dis,Ts,PredictionHorizon,ControlHorizon);

mpcobj.MV.Min = -10;
mpcobj.MV.Max = 10;
mpcobj.OutputVariables(1).Min=-1.9;
mpcobj.OutputVariables(1).Max=1.9;
% mpcobj.OutputVariables(2).Min=-0.1745;
% mpcobj.OutputVariables(2).Max=0.1745;
mpcobj.MV.ScaleFactor = 20; 
mpcobj.OutputVariables(1).ScaleFactor=1;
mpcobj.OutputVariables(2).ScaleFactor=1;
mpcobj.Weights.MVRate = 3; 
mpcobj.Weights.OutputVariables = [350 35];
mpcobj.Weights.ECR=1e9;         

