%% DISEÑO DE MPC PARA PÉNDULO INVERTIDO (ESPACIO DE ESTADOS LINEALIZADO)

clear; close all; clc;

run("qube2_rotpen_param.m");   
theta_0=0; % Ángulo inicial del péndulo
alpha_0=0;

%% Carga del modelo no lineal
nolineal_model = 'modelo_nolineal';
load_system(nolineal_model)
open_system([nolineal_model '/Modelo no lineal'],'force')

%% Linear Plant Model
% Since the MPC controller requires a linear time-invariant (LTI) plant
% model for prediction, linearize the Simulink plant model at three
% different operating points.
%
% Specify linearization input and output points
io(1) = linio([nolineal_model '/Vm'],1,'openinput');
io(2) = linio([nolineal_model '/Modelo no lineal'],1,'openoutput');
io(3) = linio([nolineal_model '/Modelo no lineal'],2,'openoutput');
io(4) = linio([nolineal_model '/Modelo no lineal'],3,'openoutput');
io(5) = linio([nolineal_model '/Modelo no lineal'],4,'openoutput');

%% Sucesivas linearizaciones

angles = [-0.3491 0 0.3491];
for ct=1:length(angles)

    % Create operating point specification.
    opspec(ct) = operspec(nolineal_model);

    % El primer estado es el ángulo del brazo -> theta.
    opspec(ct).States(1).Known = true;
    opspec(ct).States(1).x = 0;

    % Segundo estado es el angulo del péndulo -> alpha.
    opspec(ct).States(2).Known = true;
    opspec(ct).States(2).x = angles(ct);

    % El tercer estado es el ángulo del brazo -> theta_dot
    % (not zero if point is not steady state).
    opspec(ct).States(3).Known = true;
    opspec(ct).States(3).x = 0;

    % Cuarto estado es el angulo del péndulo -> alpha_dot
    % (not zero if point is not steady state).
    opspec(ct).States(4).Known = true;
    opspec(ct).States(4).x = 0;
end

% Compute operating points using these specifications.
options = findopOptions('DisplayReport',false);
[op,opresult] = findop(nolineal_model,opspec,options);

% Obtain the linear plant model at the specified operating points.
plants = linearize(nolineal_model,op,io);

for ct = 1:length(angles)
    % Extraer matrices del sistema linealizado
    [A, B, C, D] = ssdata(plants(:,:,ct,1));
    
    % Reordenar los estados: cambiar el orden según sea necesario
    order = [2 4 1 3];  % nuevo orden de los estados
    A = A(order, order);
    B = B(order, :);
    C = C(:, order);
    
    % Obtener los nombres de los estados y reordenarlos
    state_names = plants(:,:,ct,1).StateName;
    state_names_reordered = state_names(order);
    
    % Crear un nuevo objeto de sistema de espacio de estados con los estados reordenados
    reordered_plant(:,:,ct,1) = ss(A, B, C, D, plants(:,:,ct,1).Ts);
    
    % Asignar los nombres de los estados reordenados al nuevo sistema
    reordered_plant(:,:,ct,1).StateName = state_names_reordered;
end

plants=reordered_plant;
bdclose(nolineal_model)

%% Multiple MPC Designs
% Se diseña un MPC en cada punto de operación especificado

status = mpcverbosity('off');
for ct=1:length(angles)

    % Nombres de las variables
    plant = plants(:,:,ct);
    plant.InputName = {'Vm'};
    plant.OutputName = {'theta'; 'alpha';'theta_dot'; 'alpha_dot'};

    % Tipos de variables del sistema
    plant = setmpcsignals(plant,'mv',1);

    % Parametros de ajuste del controlador
    Ts = 0.002;
    PredictionHorizon = 350;
    ControlHorizon = 35;
    mpcobj = mpc(plant,Ts,PredictionHorizon,ControlHorizon);

    % Se especifican valores nominales en cada punto de operación
    mpcobj.Model.Nominal.Y = [opresult(ct).States(1).x;0];       % Salidas
    mpcobj.Model.Nominal.X = [opresult(ct).States(1).x;0;0;0];   % Estados
    mpcobj.Model.Nominal.DX = [0;0;opresult(ct).States(3).dx;opresult(ct).States(4).dx];

    % Limitaciones del motor (+-10 V)
    mpcobj.MV.Min = -1;
    mpcobj.MV.Max = 1;

    mpcobj.MV.ScaleFactor = 3;
    
%     mpcobj.OutputVariables(1).Min=-0.5;
%     mpcobj.OutputVariables(1).Max=0.5;

    % To improve controller robustness, increase the weight on the MV rate
    mpcobj.Weights.MVRate = 1;

    % To achieve balanced performance, adjust the weights on the plant
    % outputs. The first weight is associated with cart position _x_ and
    % the second weight is associated with angle _theta_.
    mpcobj.Weights.OV = [30 500 15 70];

    % Save the MPC controller to the MATLAB workspace.
    assignin('base',['mpc' num2str(ct)],mpcobj);
end
mpcverbosity(status);


% %% MPC1
% 
% Ts=0.002; % Tiempo de muestreo
% PredictionHorizon = 250;
% ControlHorizon = 50;
% mpcobj = mpc(sys,Ts,PredictionHorizon,ControlHorizon);
% 
% mpcobj.MV.Min = -10;
% mpcobj.MV.Max = 10;
% %mpcobj.OutputVariables(1).Min=-1.57;
% %mpcobj.OutputVariables(1).Max=1.57;
% mpcobj.MV.ScaleFactor = 3; % Funciona entre 1-5 (mejor 3)
% mpcobj.Weights.MVRate = 3; % Funciona entre 0.1 - 5 (al aumentar aumenta el error) (mejor 3)
% mpcobj.Weights.OutputVariables = [50 100 0 75];
% % theta se puede cambiar (siempre menor que alpha_dot) (ideal 65)
% % alpha se puede aumentar (no hay grandes cambios)
% % thta_dot entre 0 y 1
% % alpha_dot entre 100 y 80 (cuanto más grande mejora perturbaciones) 


