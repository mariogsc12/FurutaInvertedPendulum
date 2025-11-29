clc
clear all
close all

%% Modelo (FDT DISCRETA representada mediante ecuación en diferencias)

% Se asignan al reves ya que se obtiene el resultado para valores positivos
% de z y en el modelo en diferencias se usan valores negativos de z

num=1.0e-03*[0.1120 0.4073 -0.1262 -0.04107];
b0=num(1);b2=num(2);b3=num(3);b4=num(4);

den=[1 -0.9399 -0.7921 0.4233 0.3090];
a1=den(2);a2=den(3);a3=den(4);a4=den(5);

%% Modelo STATE SPACE
A=[0 0 1.0000 0;
   0 0 0 1.0000;
   0 55.1525 -4.4462 0.1816;
   0 -168.5810 4.3945 -0.5551];
B =[0;0;18.3728;-18.1591];
C=[1 0 0 0];
D=0;
%% Parametros de Sintonia del MPC
Np=10;              % Horizonte de prediccion
Nc=5;               % Horizonte de Control
lambda=5;           % Parametro de ponderacion
delta=0.01;          % Parametro de ponderacion

%% 1. Creación de las matrices Ap, Bf y Bp

Na=size(den,2)-1;
Nb=size(num,2);
A1=eye(Np);
A2 = zeros(Np, Na);
B1=zeros(Np,Nb);
B2 = eye(Np);

den_hat=den;

% Crear el vector con los terminos a_hat
for i = length(den_hat):-1:2
    den_hat(i) = den_hat(i) - den_hat(i-1);
end

% Crear la matriz A1
for i = 1:Np
    num_elements = min(Na, Np - i); % Número de elementos que caben en la columna i por debajo de la diagonal
    if num_elements > 0
        A1(i + 1:i + num_elements, i) = den_hat(2:num_elements + 1)'; % Asignar los elementos de 'den' a la fila
    end
end

% Rellenar la matriz A2
for i = 1:Na+1
    num_elements = min(Na, Na - i+1); % Número de elementos que caben en la fila i (contando con la diagonal)
    A2(i, i:i+num_elements-1) = den(end:-1:end-num_elements+1);
end

% Rellenar la matriz B1
for i = 1:Nb
    num_elements = min(Nb, Nb - i+1); % Número de elementos que caben en la fila i (contando con la diagonal)
    B1(i, i:i+num_elements-1) = num(end:-1:end-num_elements+1);
end

% Crear la matriz B2
for i = 1:Np
    num_elements = min(Nb, Np - i+1); % Número de elementos que caben en la columna i por debajo de la diagonal
    if num_elements > 0
        B2(i:i + num_elements-1, i) = num(1:num_elements)'; % Asignar los elementos de 'den' a la fila
    end
end

Ap=-inv(A1)*A2;
Bp=inv(A1)*B1;
Bf=inv(A1)*B2;

%% 2. Parámetros de ajuste
Q=eye(Np);
R=eye(Np);

%% 3. Calculo de la matriz M

M= inv(Bf'*Q*Bf + R)*Bf'*Q;
m1=M(1,:);


%% Loop de Control

% Creación de vectores 
n=5; %(para testeo)
yp=zeros(n+1,1);
Delta_up=zeros(n-1,1);
yl_hat=0;
yl=0;
yk_calc=0;
yk_meas=0;
y=0;

% Inicializa parametros de Simulacion
nit=2000;    % Numero de iteraciones
Delta_u=0;
u_ant(1:10) = 0;
u(1:20) = 0; ym(1:20) = 0; r(1:5) = 0;

xm=[0;0];
% Referencia (paso 7)
r(5:1000) = -2; r(1000:2000) = 2; %r(200:300) = 3; r(300:nit) = 4;

for k=2:nit
    ym(k)=y;
    
    % Se desplaza en una unidad el vector yp (ojo de abajo arriba)
    yp(1:end-2) = yp(2:end-1); % Desplaza los elementos hacia arriba
    yp(end) = y; % Define el ultimo elemento

    yl=Ap*yp+Bp+Delta_up;        % Pasos 4,5,6
    yl_hat=yl+(yk_meas-yk_calc); 

    epsilon = r(k)-yl_hat;       % Paso 8

    Delta_u=m1*epsilon;            % Paso 9
    u(k)=u(k-1)+Delta_u;           

    % Se aplica sobre la planta
    xm_old=xm;                    % Guardo los estados anteriores
    xm=Am*xm+Bm*u(k);             % Calculo los estados actuales
    y=Cm*xm;                      % Salida actual
    
    % Se desplaza en una unidad el vector Delta_up (ojo el primero es u(k-1))
    Delta_up(1:end-2) = Delta_up(2:end-1); % Desplaza los elementos hacia arriba
    Delta_up(end) = Delta_u; % Define el ultimo elemento
end

nm=nit;

t = 0:Ts:(nm-1)*Ts;


%% Cálculo de los polos del sistema


%% Generación de las gráficas
figure
subplot(2,1,1)
stairs(t,r,'--k','Linewidth',2), hold on
stairs(t,ym,'-r','Linewidth',2)
% stairs(t,ym_no_control,'-b','Linewidth',2)
xlabel('Tiempo (s)');
ylabel('Salida');
legend('Referencia','Salida con Control','Salida sin Control','Location','SouthEast')
grid on;

subplot(2,1,2)
stairs(t,u,'b','Linewidth',2)
xlabel('Tiempo (s)');
ylabel('Control');
legend('u')
grid on;
