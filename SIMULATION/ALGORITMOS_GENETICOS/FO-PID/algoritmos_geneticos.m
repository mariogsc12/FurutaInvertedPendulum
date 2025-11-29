


%% ALGORITMOS GENETICOS

n_var = 10;  % Número de variables
lb = [0.01 0 0 0.001 0.1 0 0 0 0.001 0.001];  % Límites inferiores
ub = [20 10 10 1.5 1.5 70 10 10 1.5 1.5];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 25;

% Valor inicial deseado
initial_params = [0.6506         0    0.8298    0.5395    1.1591   64.5865    6.1907    1.5638    1.0313    0.9987];  

% Asegurarse de que los valores iniciales están dentro de los límites
if any(initial_params < lb) || any(initial_params > ub)
    error('Valores iniciales fuera de los límites especificados.');
end

% Crear la población inicial con el valor especificado y otros valores aleatorios
initialPopulation = [initial_params; lb + rand(PopSize - 1, n_var) .* (ub - lb)];

options = gaoptimset('Display', 'off', ...
    'Generations', MaxGenerations, ...
    'PopulationSize', PopSize, ...
    'PlotFcn', @gaplotbestf, ...
    'InitialPopulation', initialPopulation, ...
    'SelectionFcn', @selectiontournament, ...  % Selección por torneos
    'MutationFcn', @mutationpositivebasis)



obj = @(param) optimization(param);

% GA command
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

%% RESULTADOS
% 0.2480         0    0.7970    0.9748    0.9832   45.5108    0.4757    2.6275    0.9832    0.9758
% 0.6506         0    0.8298    0.5395    1.1591   64.5865    6.1907    1.5638    1.0313    0.9987
% 0.6506         0    0.8298    0.5395    1.1591   64.5865    6.1907    1.5638    1.0313    0.9987