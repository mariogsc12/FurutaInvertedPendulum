%% ALGORITMOS GENETICOS

n_var = 6;  % Número de variables
lb = [0 0 0 0 0 0];  % Límites inferiores
ub = [5 2 5 100 50 50];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 15;

options = gaoptimset('Display', 'off', ...
    'Generations', MaxGenerations, ...
    'PopulationSize', PopSize, ...
    'PlotFcn', @gaplotbestf, ...
    'SelectionFcn', @selectiontournament, ... 
    'MutationFcn', @mutationpositivebasis)



obj = @(param) optimization(param);

% GA command
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

%% RESULTADOS
% --- PID ---
% 1.0908    0.1943    2.4287   84.0717   23.4695   11.4488
% 0.8043    0.6064    3.0933   50.3441   26.9077   36.3079
% 1.3605    0.0169    4.7603   97.6559   27.8995    6.5267

% --- PI-D ---
