


%% ALGORITMOS GENETICOS

n_var = 7;  % Número de variables
lb = [0.1 0.1 0.01 0.01 0 0.001 0.001];  % Límites inferiores
ub = [10 500 5 1 5 5 1.5];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 10;

% Valor inicial deseado
initial_params = [0.5   350.0351   0.94   0.87   0.4 0.6 0.995];  % Ajustar según lo necesario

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
% UP
% 114.1519  106.4011    5.9143   10.0000    1.1379    2.7102    0.0042
% 224.3005   78.0351   26.4445   13.3775    3.4649    0.9400    0.0231
% DOWN 
% 196.2746    7.1919    0.8269    0.8785    0.4516    0.4976    0.0013 - top
% 196.3491    7.1913    0.8269    0.8789    0.4520    0.4982    0.0009