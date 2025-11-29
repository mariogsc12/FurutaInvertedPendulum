%% CONTROL MPC SIN RESTRICCIONES MOTOR DC QUBE SERVO2
run qube2_dc_param.m ;

%% Creación del ss
Ts=0.01;
% Espacio de estados continuo
Ac=[-5 0;1 0];
Bc=[1;0];
Cc=[0 117.5];
Dc=[0];
sys_con=ss(Ac,Bc,Cc,Dc);

% Discretización del espacio de estados
sys_dis=c2d(sys_con,Ts);
[Am,Bm,Cm,Dm]=ssdata(sys_dis);

%% Parametros de ajuste del mpc
Np=800;
Nc=20;
lambda=5;
delta=0.01;  
[Kx,Ky]=mpc_gain(Am,Bm,Cm,Np,Nc,lambda,delta);
disp(Kx)
