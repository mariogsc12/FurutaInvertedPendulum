function J=optimization(param)

%% Modelo de la planta
Ts=0.002; % Tiempo de muestreo

% Espacio de estados continuo
Ac =[0         0    1.0000         0;
    0         0         0    1.0000;
    0   55.1525   -4.4462   -0.1816;
    0  -168.5810   -4.3945   -0.5551
    ];
Bc = [0;0;18.3728;18.3728];
Cc = [1 0 0 0;0 1 0 0];
Dc = [0 ;0];
sys_c = ss(Ac,Bc,Cc,Dc);

% Conversión a espacio de estados discreto
sys = c2d(sys_c,Ts);
[Am, Bm, Cm, Dm] = ssdata(sys);


%% Parámetros de Sintonia del MPC
Np = param(1);                  % Horizonte de predicción
Nc = param(2);                    % Horizonte de Control
lambda = param(3);             % Parámetro de ponderación incremento control
delta_theta = param(4);         % Parámetro de ponderación y1 = theta
delta_alpha = param(5);   % Parámetro de ponderación y2 = theta
delta=[delta_theta delta_alpha];

Np = round(Np);
Nc = round(Nc);
[Kx,Ky]=mpc_gain_MIMO(Am,Bm,Cm,Np,Nc,lambda,delta);

assignin('base','Kx',Kx);
assignin('base','Ky',Ky);
sim("mpc2.slx");

J=cost(end);

end