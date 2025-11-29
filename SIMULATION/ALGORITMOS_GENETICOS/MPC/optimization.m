function J=optimization(param)

A = [0     0      1       0;
     0     0      0       1;
     0  55.15  -4.446  -0.1816;
     0 168.6   -4.395  -0.5551];

B = [0;
     0;
     18.37;
     18.16];

C = [1 0 0 0; 0 1 0 0];

D = [0;0];
sys=ss(A,B,C,D);
Ts=0.002; % Tiempo de muestreo
sys_dis=c2d(sys,Ts);

PredictionHorizon = 330;
ControlHorizon = 10;

mpcobj = mpc(sys_dis,Ts,PredictionHorizon,ControlHorizon);

mpcobj.MV.Min = -3;
mpcobj.MV.Max = 3;
mpcobj.OutputVariables(1).Min=-1.9;
mpcobj.OutputVariables(1).Max=1.9;
mpcobj.OutputVariables(2).Min=-0.34;
mpcobj.OutputVariables(2).Max=0.34;
mpcobj.MV.ScaleFactor = 20; 
mpcobj.Weights.MVRate = param(3); 
mpcobj.Weights.OutputVariables = [param(1) param(2)];


assignin('base','mpcobj',mpcobj);
sim("mpc_.slx");

J=cost(end);

end