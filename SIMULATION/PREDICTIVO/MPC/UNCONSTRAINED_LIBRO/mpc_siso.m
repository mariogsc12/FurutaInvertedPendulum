clc
clear all
close all

%p=menu('EEMPC','Con Restricciones','Sin Restricciones');
p=2;
%% Modelo servomecanismo de posición
tau = 2;
km= 100;
Ts=0.1;

% Espacio de estados continuo
Ac=[-5 0;1 0];
Bc=[1;0];
Cc=[0 117.5];
Dc=[0];
sys_c = ss(Ac,Bc,Cc,Dc);

% Conversion a espacio de estados discreto
sys = c2d(sys_c,Ts);
[Am, Bm, Cm, Dm] = ssdata(sys);
step(sys);

%% Parametros de Sintonia del MPC
Np=100;              % Horizonte de prediccion
Nc=5;               % Horizonte de Control
lambda=5;           % Parametro de ponderacion
delta=0.01;          % Parametro de ponderacion

%% Desarrollo del MPC
Ql=eye(Nc)*lambda;  % Matriz de Ponderacion
Qd=eye(Np)*delta; 

Na=size(Am);
Om=zeros(1,Na(1)); % Numero de zeros para completar la matriz aumentada
% Espacio de estados
A=[Am Om';Cm*Am 1];
B=[Bm;Cm*Bm];
C=[Om 1];
D=Dm;
% Calculo de la matriz G y vector de respuesta libre F
h(1,:)=C;       % Auxiliar para calcular G
F(1,:)=C*A;     % Calculo del vetor F
for kk=2:Np
    h(kk,:)=h(kk-1,:)*A;  % Voy calculado C*A aumentando el indice de A
    F(kk,:)= F(kk-1,:)*A; % Voy aumentando el indice de A
end
v=h*B;              % Multiplico por B para obtener la primera columna de G
G=zeros(Np,Nc);   % Creo la Matriz G
G(:,1)=v;         % Coloco los datos en la matriz G

for i=2:Nc % expansión horizontal (multiplico por B)
    G(:,i)=[zeros(i-1,1);v(1:Np-i+1,1)]; % Expando en toda la Matriz G
end
%% Loop de Controle
% Inicializa parametros de Simulacion
nit=2000;    % Numero de iteraciones
inc_u=0;
u_ant(1:10) = 0;
u(1:20) = 0; ym(1:20) = 0; r(1:5) = 0;

% Referencia
r(5:1000) = -2; r(1000:2000) = 2; %r(200:300) = 3; r(300:nit) = 4;

[n,n_in]=size(B);       % Salvo la dimension de B
xm=[0;0];               % Estados iniciales del Proceso
Xf=zeros(n,1);          % Realimentacion de estados
y=0;
ym_no_control = zeros(1, nit); % Salida sin control
xm_no_control = [0;0];        % Estados iniciales sin control

time = zeros(2, nit); % Variable para almacenar el tiempo
for k=2:nit
    ym(k)=y;

    %----------- Restriccion en la Señal de Control -----------------%
    Triang=tril(ones(Nc));  
    T=ones(Nc,1);
    u_max=2*ones(Nc,1);  
    u_min=-2*ones(Nc,1);
    %----------- Restriccion en la salida (estados) -----------------%
    x_max=5*ones(Np,1);  
    x_min=-5*ones(Np,1);
    
    a=[Triang; -Triang;G;-G];
    %b=[u_max-T*u(k-1); T*u(k-1)-u_min]
    b=[u_max-T*u(k-1); T*u(k-1)-u_min;x_max-F*Xf; F*Xf-x_min];
    
    H=(G'*Qd*G+Ql);
    Fo=(F*Xf-r(k)*ones(Np,1))'*Qd*G;
    
    % Calculo del Control
    if p==1
    %---------------------------Con restriccion --------------------------
        options = optimset('LargeScale', 'off', 'TolFun', 1e-8, 'TolX', 1e-8);
        tic
        [x,fval,exitflag] = quadprog(H,Fo,a,b,[],[],[],[],[],options);
        time(k)=toc;
        inc_u=x(1);
    end
    if p==2
    %---------------------------Sin restriccion --------------------------
        Mn=inv(H)*G'*Qd;
        K1=Mn(1,:);            % Tomo la primera línea del incremento de control
        % disp(K1);
        inc_u=K1*(r(k)-F*Xf);  % Incremento de control    
    end
    %-----------------------------------------------------------------------------------
    
    u(k)=u(k-1)+inc_u;            % Calculo de la ley de control
    xm_old=xm;                    % Guardo los estados anteriores
    xm=Am*xm+Bm*u(k);             % Calculo los estados actuales
    y=Cm*xm;                      % Salida actual
    Xf=[xm-xm_old;y];             % Calculo los estados realimentados

    % Simulación sin control (respuesta a la referencia directamente)
    xm_no_control = Am*xm_no_control + Bm*r(k);
    ym_no_control(k) = Cm*xm_no_control;
end

nm=nit;

t = 0:Ts:(nm-1)*Ts;

% Cálculo del tiempo que tarda de media el proceso de optimización
% disp(sum(time(1,:))/(nit-1));

%% Cálculo de los polos del sistema
Kx = K1*F;
Ky= Mn*ones(1,Np)'; Ky=Ky(1);
disp(eig(A-B*Kx));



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
