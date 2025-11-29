%% ALGORITMOS GENETICOS

n_var = 5;  % Número de variables
lb = [1 1 0.1 0.1 1];  % Límites inferiores
ub = [20 20 2 2 250];   % Límites superiores

% Valor inicial deseado
initial_params = [15 5 1.5 2 200];  % Ajustar según lo necesario

% Asegurarse de que los valores iniciales están dentro de los límites
if any(initial_params < lb) || any(initial_params > ub)
    error('Valores iniciales fuera de los límites especificados.');
end

% GA options
PopSize = 20;
MaxGenerations = 15;

% Crear la población inicial con el valor especificado y otros valores aleatorios
initialPopulation = [initial_params; lb + rand(PopSize - 1, n_var) .* (ub - lb)];

options = gaoptimset('Display', 'off', 'Generations', MaxGenerations, ...
    'PopulationSize', PopSize, 'InitialPopulation', initialPopulation, ...
    'PlotFcn', @gaplotbestf);

obj = @(param) optimization(param);

% GA command
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

%% RESULTADOS
% [10.1168    6.5153    0.3973    0.3409  227.1050] --> J=1.1363
% [3.4682    3.8952    0.1193    0.3386  205.6648] 