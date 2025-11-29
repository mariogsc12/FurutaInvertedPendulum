


%% ALGORITMOS GENETICOS

n_var = 3;  % Número de variables
lb = [0 0 0 ];  % Límites inferiores
ub = [10 10 10 ];   % Límites superiores

% GA options
PopSize = 20;
MaxGenerations = 20;

% Valor inicial deseado
initial_params = [5 2 0.8];  % Ajustar según lo necesario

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
% 0.4912  497.3068    0.8604    0.8750    0.7999    0.6362    0.7816
%   3.5363  929.3867    0.5000    0.1246    0.5278    0.5070    0.7306