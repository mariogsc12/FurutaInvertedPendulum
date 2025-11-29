% Espacio de estados continuo
Am =[0 0 1.0000 0;0 0 0 1.0000;0 55.1525 -4.4462 -0.1816; 0 168.5810 -4.3945 -0.551];
Bm = [0;0;18.3728;18.3728];
Cm = [1 0 0 0;1 0 0 0];
Dm = [0 ;0];

[q,n]=size(Cm);
[n,m]=size(Bm);
A=zeros(n+q,n+q);
A(1:n,1:n)=Am;
A(n+1:n+q,1:n)=Cm;
B=zeros(n+q,m);
B(1:n,:)=Bm;
C=zeros(q,n+q);
C(:,n+1:n+q)=eye(q,q);

% Parámetros de ajuste
%Q=diag([10 10 0 0 175 200]);
Q=diag([50 10 0.25 0.15 200 10]);
R=1;
p=1.75; % Scaling factor --  affects the response time of a set of Laguerre
N=10; % Number of Laguerre parameters for input
Tp=400; % Prediction Horizon

%% Cálculo de las ganancias

[Omega,Psi]=cmpc(A,B,p,N,Tp,Q,R);

[Ap1,L1]=lagc(p,N);
Lzerot=zeros(m,N);
Lzerot(1,1:N)=L1';
%Lzerot(2,N+1:N*q)=L2';

K_mpc=Lzerot*(Omega\Psi);  %% OJO -> OPERADOR \
Acl=A-B*K_mpc(1,:);
poles_mpc=(sort(eig(Acl)));
disp(K_mpc);

Kx=K_mpc(1,:);
Ky=K_mpc(1,5:6);

% [Klqr,S,poles_lqr]=lqr(A,B,Q,R);

disp("Polos_mpc:");disp(poles_mpc);
run qube2_rotpen_param.m;