


%% ALGORITMOS GENETICOS

n_var = 4;  % Número de variables
lb = [0.1 0.1 0.000001 0.001];  % Límites inferiores
ub = [500 500 1 1.5];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 30;

% Valor inicial deseado
initial_params = [4 8 0.0001 1];  % Ajustar según lo necesario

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
    'SelectionFcn', @selectionuniform, ...  % Selección por torneos
    'MutationFcn', @mutationpositivebasis)



obj = @(param) optimization(param);

% GA command
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

%% RESULTADOS
% 4.4456    8.2615    0.4264
% 4.0798    8.5686    0.9244    1.2207