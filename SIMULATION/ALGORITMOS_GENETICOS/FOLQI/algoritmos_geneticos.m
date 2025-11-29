%% ALGORITMOS GENETICOS

n_var = 8;  % Número de variables
lb = [0 0 0 0 1 0 0 0];  % Límites inferiores
ub = [200 20 2 2 250 1.5 1.5 1.5];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 15;

options = gaoptimset('Display', 'off', ...
    'Generations', MaxGenerations, ...
    'PopulationSize', PopSize, ...
    'PlotFcn', @gaplotbestf, ...
    'SelectionFcn', @selectionuniform, ... 
    'MutationFcn', @mutationpositivebasis)

obj = @(param) optimization(param);

% GA command
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

%% RESULTADOS
% 11.3494   13.7304    0.8061    0.5268  237.7636    0.9668    1.2959    1.2979
% 11.8454    5.0580    1.5084         0  217.1762    0.9898    1.1156    1.0811 -> buenooo 
% 17.2266    1.2500    0.5768    0.8799  242.7566    1.0000    0.6383    0.4608
% 10.5409   13.9920    0.5527    0.1662  115.0123    0.9244    1.0909    1.0578
% 0.2496    1.6481    0.2552         0   51.3205    0.9634    1.0145    0.9905
% 3.0422    7.8515    0.1342    1.3656  132.1508    0.8709    0.8644    0.7102
% 6.2776    9.2337    0.8729    1.0906  216.1020    0.9496    1.0426    1.0000