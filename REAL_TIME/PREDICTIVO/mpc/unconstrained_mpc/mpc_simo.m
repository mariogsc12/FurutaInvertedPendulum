% EXPANSIÓN DEL SSMPC SIN RESTRICCIONES A UN SISTEMA SIMO
% MARIO GÓMEZ SÁNCHEZ-CELEMÍN

clc
clear all
close all

%% Modelo de la planta
Ts=0.002; % Tiempo de muestreo

% Espacio de estados continuo
Ac =[
    0         0    1.0000         0;
    0         0         0    1.0000;
    0   55.1525   -4.4462   -0.1816;
    0  168.5810   -4.3945   -0.5551
    ];
Bc = [0;0;18.3728;18.3728];


% Ac =[
%     0         0    1.0000         0;
%     0         0         0    1.0000;
%     0   152.0057   -12.2542   -0.5005;
%     0  264.3080   -12.1117   -0.87002
%     ];
% Bc = [0;0;50.6372;50.0484];
Cc = [1 0 0 0;0 1 0 0];
Dc = [0 ;0];
sys_c = ss(Ac,Bc,Cc,Dc);

% Conversión a espacio de estados discreto
sys = c2d(sys_c,Ts);
[Am, Bm, Cm, Dm] = ssdata(sys);
% step(sys);

%% Parámetros de Sintonia del MPC
Np = 300;                  % Horizonte de predicción
Nc = 30;                    % Horizonte de Control
lambda = 10000;             % Parámetro de ponderación incremento control
delta_theta = 15;         % Parámetro de ponderación y1 = theta
delta_alpha = 12;   % Parámetro de ponderación y2 = theta
delta=[delta_theta delta_alpha];

% MODELO 1 - PARAMS 300 30 10000 15 12
% MODELO 1 - PARAMS 700 25 50000 1 0.5
% MODELO 2 - PARAMS 700 500 1200 1.2 2
%[kx,ky]=mpc_gain_MIMO(Am,Bm,Cm,Np,Nc,lambda,delta);

%% Desarrollo del MPC (offline)

n = size(Am,1);    % Número de estados
q=size(Cm,1);      % Número de salidas
m=size(Bm,2);      % Número de entradas

% Matriz de Ponderación del incremento de control
for fila=1:m
    Ql(fila,fila)=lambda(1,fila);
end
for fila=m+1:m*Nc
    for Nin=1:m
        if mod(fila,m) == m-Nin    
            Ql(fila,fila) = lambda(1,Nin);
            break
        end
    end
end

% Matriz de ponderación de la salida
for fila=1:q*Np
     for Nout=1:q
          if fila<Nout*Np + 1  
              Qd(fila,fila) = delta(1,Nout);
              break
          end
    end
 end
%% Qd(q*Np,q*Np)=delta(1,q);

Onxq = zeros(n,q); % Número de ceros para completar la matriz aumentada
I=eye(q);          % Matriz identidad para completar la matriz aumentada

% Espacio de estados aumentado
A = [Am Onxq; Cm*Am eye(size(Cm, 1))];
B = [Bm; Cm*Bm];
C = [Onxq' I];
D = Dm;

% Calculo de la matriz H y vector de respuesta libre F
F(1:q,:)=C*A;     % Calculo del vetor F

for fila = q+1:2:Np*q
    if mod(fila-1,q) == 0
        F(fila:fila+q-1,:) = F(fila-q:fila-1,:) * A;  % Aumentar el índice de A en F
    end
end

v = F * B;                  % Multiplicación por B para obtener la primera columna de G
H = zeros(q*Np, Nc);        % Crear la matriz G de ceros
H(q+1:end,1:m)=v(1:end-q,1:m);
H(1:q,1:m)=C*B;

% Expansión horizontal de la matriz G
for i = 2:Nc*m                           % Desde la segunda columna hasta Nc
    H(i:i+q-1,i)=C*B;
    H(q*i+1:end,i) = F(1:end-q*i,:)*B; % Rellenar la primera parte de la columna con el vector v
end

% Calculo de las matrices Kx y Ky
Rs=ones(q,q*Np)';
sol=(H'*Qd*H+Ql);
Mn = inv(sol) * H' * Qd;

auxMatrix = zeros(m, Nc);auxMatrix(:, 1:m) = eye(m);

Kx = auxMatrix*Mn*F;
Ky= (Kx(1,n+1:end));

%% Loop de Control

% Inicializa parámetros de Simulación

nit = 20000;                     % Número de instantes
inc_u = zeros(size(Bm, 2), 1);
u_ant = zeros(size(Bm, 2), 10);
u = zeros(size(Bm, 2), 20);
ym = zeros(size(Cm, 1), 20); 
r = zeros(size(Cm, 1), 5);   % 5 primeros instantes iniciados con ref=0

% Referencia
r1(:, 5:10000) = -1; r1(:, 10000:20000) = 1; %r(:, 200:300) = 3; r(:, 300:nit) = 4;
r2(:, 5:10000) = 0; r2(:, 10000:20000) = 0; %r(:, 200:300) = 3; r(:, 300:nit) = 4;
r=[r1 ;r2];

[n, n_in] = size(B);            % Salvo la dimensión de B
xm = zeros(size(Am, 1), 1);     % Estados iniciales del Proceso
Xf = zeros(n, 1);               % Realimentación de estados
y = zeros(size(Cm, 1), 1);


for k = 2:nit
    ym(:, k) = y;


    inc_u=Ky*r(:,k)-Kx*Xf;

    u(k)=u(k-1)+inc_u;            % Calculo de la ley de control
    xm_old=xm;                    % Guardo los estados anteriores
    xm=Am*xm+Bm*u(k);             % Calculo los estados actuales
    y=Cm*xm;                      % Salida actual
    Xf=[xm-xm_old;y];             % Calculo los estados realimentados

end

nm = nit;

t = 0:Ts:(nm-1)*Ts;

%% Cálculo de los polos del sistema realimentado
disp(eig(A-B*Kx));


%% Generación de las gráficas
figure

% Primera gráfica (superior)
subplot(3,1,1)
stairs(t, r(1,:), '--k', 'LineWidth', 2), hold on
stairs(t, ym(1,:), '-r', 'LineWidth', 2)
xlabel('Tiempo (s)');
ylabel('Salida');
legend('Referencia', 'Salida con Control', 'Location', 'SouthEast')
grid on;

% Segunda gráfica (centro)
subplot(3,1,2)
stairs(t, ym(2,:), '-g', 'LineWidth', 2)  % Gráfica de ym(2)
xlabel('Tiempo (s)');
ylabel('Salida ym(2)');
legend('ym(2)', 'Location', 'SouthEast')
grid on;

% Tercera gráfica (inferior)
subplot(3,1,3)
stairs(t, u(1,:), 'b', 'LineWidth', 2)
xlabel('Tiempo (s)');
ylabel('Control');
legend('u', 'Location', 'SouthEast')
grid on;

% Ajuste de espaciado entre subplots
spacing = 0.05;  % Espacio entre subplots
position = get(gcf, 'Position');
position(4) = position(4) + spacing;  % Aumentar altura para ajustar espaciado
set(gcf, 'Position', position);

run qube2_rotpen_param.m   
