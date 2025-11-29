%% ALGORITMOS GENETICOS

n_var=3;
lb=[10 1 0.01];
ub=[400 100 10];

% qube2_rotpen_param;

% GA options
PopSize = 20;
MaxGenerations = 50;

% Definir las opciones del algoritmo genético con las funciones por defecto de MATLAB
options = gaoptimset('Display', 'off', 'Generations', MaxGenerations, ...
    'PopulationSize', PopSize, ...
    'SelectionFcn', @selectionuniform, ...       % Selección uniforme
    'CrossoverFcn', @crossoverscattered, ...     % Cruce disperso
    'MutationFcn', @mutationadaptfeasible, ...   % Mutación basada en factibilidad (base positiva)
    'PlotFcn', @gaplotbestf);                    % Gráfica de la mejor aptitud

obj = @(param) optimization(param);

% GA command
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

