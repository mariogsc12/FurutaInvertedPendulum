


%% ALGORITMOS GENETICOS

n_var = 6;  % Número de variables
lb = [0 300 0 0 0.0000001 0.000001];  % Límites inferiores
ub = [5 1000 1 1 1 1];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 30;

% Valor inicial deseado
initial_params = [0.55 500 0.7 0.35 0.04 0.65];  % Ajustar según lo necesario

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
% 0.5121  500.2688    0.7011    0.3191    0.2162    0.5223
% 0.5267  473.9377    0.3619    0.4127    0.4132    0.5699
% 0.2054  499.7957    0.9458    0.8750    0.4067    0.6452 --> muy top
% 3.6531  370.6837    0.9100    0.3786    0.4387    0.6503
