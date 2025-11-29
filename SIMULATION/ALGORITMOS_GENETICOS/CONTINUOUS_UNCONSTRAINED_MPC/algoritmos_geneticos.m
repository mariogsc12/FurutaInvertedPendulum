%% ALGORITMOS GENETICOS

n_var = 9;
lb = [0 0 0 0 100 0 300 0.75 3];
ub = [100 100 5 5 500 100 600 2 15];

% Configuración del algoritmo genético
PopSize = 20;
MaxGenerations = 20;

% Valor inicial deseado
initial_params = [10 10 0 0 200 50 400 1.75 10];  % Ajustar según lo necesario

% Asegurarse de que los valores iniciales están dentro de los límites
if any(initial_params < lb) || any(initial_params > ub)
    error('Valores iniciales fuera de los límites especificados.');
end

% Crear la población inicial con el valor especificado y otros valores aleatorios
initialPopulation = [initial_params; lb + rand(PopSize - 1, n_var) .* (ub - lb)];

% Definir las opciones del algoritmo genético
options = gaoptimset('Display', 'off', ...
    'Generations', MaxGenerations, ...
    'PopulationSize', PopSize, ...
    'InitialPopulation', initialPopulation, ... % Población inicial personalizada
    'PlotFcn', @gaplotbestf, ...
    'SelectionFcn', @selectiontournament, ... 
    'MutationFcn', @mutationuniform);

% Definir la función objetivo
obj = @(param) optimization(param);

% Ejecutar el algoritmo genético
[param, best] = ga(obj, n_var, [], [], [], [], lb, ub, [], options);

% ---- RESULTADOS (PARAM)-----
