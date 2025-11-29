%% GRÁFICAS COMPARACIÓN SSMPC

% Configuración de propiedades comunes
font_size = 9; % Tamaño de fuente fijo
line_width = 1; % Grosor de línea fijo

% Configuración del tamaño
height = 18;
width = 5;

%% INICIAL


% Cargar datos
p075_N10 = load('ssmpc_sim_p0_75_N10.mat');
p175_N10 = load('ssmpc_sim_p1_75_N10.mat');
p175_N3 = load('ssmpc_sim_p1_75_N3.mat');
p025_N10 = load('ssmpc_sim_p0_25_N10.mat');

ini_muestras = 0/0.002 + 1;
num_muestras = 20 / 0.002 + 1;

time = p075_N10.ans(1, ini_muestras:num_muestras); 
ref= p075_N10.ans(4,ini_muestras:num_muestras);


% Graficar 
figure('Name', 'SSMPC - THETA', 'NumberTitle', 'off');
plot(time, p025_N10.ans(2,ini_muestras:num_muestras), 'DisplayName', '$p=0.25 \ N=10$', 'LineWidth', line_width); hold on;
plot(time, p075_N10.ans(2,ini_muestras:num_muestras), 'DisplayName', '$p=0.75 \ N=10$', 'LineWidth', line_width); hold on;
plot(time, p175_N3.ans(2,ini_muestras:num_muestras), 'DisplayName', '$p=1.75 \ N=3$', 'LineWidth', line_width); hold on;
plot(time, p175_N10.ans(2,ini_muestras:num_muestras), 'DisplayName', '$p=1.75 \ N=10$', 'LineWidth', line_width); hold on;
plot(time, ref  , '--k', 'DisplayName', 'Referencia', 'LineWidth', line_width); 
xlabel('tiempo (s)', 'FontSize', font_size, 'Interpreter', 'latex');
ylabel('$\theta$ (deg) ', 'Interpreter', 'latex'); 
legend('Location', 'northwest', 'Interpreter', 'latex'); 
box off; % Quitar el recuadro
grid on;
set(gca, 'XColor', 'k', 'YColor', 'k'); % Asegurar que los ejes X e Y sean visibles
set(gca, 'TickDir', 'out'); % Poner las marcas fuera de la gráfica
set(gca, 'FontSize', font_size); % Establecer tamaño de fuente
ylim([-80, 140]); % Reemplaza y_min y y_max con los valores deseados
% Ajustar la posición de la etiqueta del eje Y
h = get(gca, 'ylabel');
set(h, 'Units', 'normalized');
pos = get(h, 'Position');
set(h, 'Position', [pos(1) + 0.01, pos(2), pos(3)]); % Ajustar para mover la etiqueta más cerca del eje

% Ajustar el tamaño de la figura
set(gcf, 'Units', 'centimeters'); % Cambiar la unidad de la figura a centímetros
set(gcf, 'Position', [1, 1, height, width]); % Ajustar el tamaño de la figura (ancho, alto) en centímetros

