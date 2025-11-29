%% DISEÑO DE MPC PARA PÉNDULO INVERTIDO (ESPACIO DE ESTADOS LINEALIZADO)

clear; close all; clc;

qube2_rotpen_param;

Rm = 8.4;
kt = 0.042;
km = 0.042;
r = 0.085;
mr=0.0950;
Jr = mr*r^2/3;
br = 1e-3; 
mp = 0.024;
Lp = 0.129;
l = Lp/2;
Jp = mp*Lp^2/3;
bp = 5e-5; 
g = 9.81;

Par = [Rm;kt;km;r;Jr;br;mp;l;Jp;bp;g];

%% Diseño del NMPC

nx=4; % Número de estados
ny=4; % Número de salidas
nu=1; % Número de entradas

nlobj=nlmpc(nx,ny,nu);
nlobj.States(1).Name='theta';
nlobj.States(2).Name='alpha';
nlobj.States(3).Name='theta_dot';
nlobj.States(4).Name='alpha_dot';
nlobj.MV.Name='V';

nlobj.Model.StateFcn='pendulumCT0';
nlobj.Model.OutputFcn='output';
nlobj.Model.IsContinuousTime=true;
nlobj.Model.NumberOfParameters=1;

Ts=0.1; % Tiempo de muestreo
nlobj.PredictionHorizon = 8;
nlobj.ControlHorizon = 2;
nlobj.Ts=Ts; 

% nlobj.Jacobian.OutputFcn= @(x,u,Ts) [1 0 0 0;0 1 0 0];

nlobj.MV.Min = -10;
nlobj.MV.Max = 10;
% nlobj.OV(1).Min = -2;
% nlobj.OV(1).Max = 2;
nlobj.MV.ScaleFactor = 20;
nlobj.Weights.ManipulatedVariablesRate = 0.1;
nlobj.Weights.ECR = 1e100;

nlobj.Weights.OutputVariables = [10 300 5 5];

%% Validación del controlador
x0=[0.1;3;0.2;0.3];
u0=0.4;
validateFcns(nlobj,x0,u0,[],{Ts});

mdl='NMPC';
open_system(mdl);
createParameterBus(nlobj,[mdl '/Nonlinear MPC Controller'],'myBusObject',{Ts});
