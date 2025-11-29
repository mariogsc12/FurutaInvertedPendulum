% Espacio de estados continuo
Am =[0 0 1.0000 0;0 0 0 1.0000;0 55.1525 -4.4462 -0.1816; 0 168.5810 -4.3945 -0.551];
Bm = [0;0;18.3728;18.3728];
Cm = [1 0 0 0;0 1 0 0];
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
Q=diag([20 20 0 0 200 200]);
R=0.01;
p=1.75; % Scaling factor --  affects the response time of a set of Laguerre
N=4; % Number of Laguerre parameters for input
Tp=500; % Prediction Horizon

%% Cálculo de las ganancias

[Omega,Psi]=cmpc(A,B,p,N,Tp,Q,R);

[Ap1,L1]=lagc(p,N);
Lzerot=zeros(m,N);
Lzerot(1,1:N)=L1';
%Lzerot(2,N+1:N*q)=L2';

K_mpc=Lzerot*(Omega\Psi);
Acl=A-B*K_mpc(1,:);
poles_mpc=(sort(eig(Acl)));
disp(K_mpc);

Kx=K_mpc(1,:);
Ky=K_mpc(1,5:6);

% [Klqr,S,poles_lqr]=lqr(A,B,Q,R);

disp("Polos_mpc:");disp(poles_mpc); % disp("Polos_lqr:");disp(poles_lqr);
run qube2_rotpen_param.m;

%% Controller tuning via extreemum seeking

% Se parte de un ajuste manual funcional: 
%% AJUSTE DE Tp
% Q=diag([2 2 0 0 50 50]),p=2,N=5,Tp=600 --> J= 175.6 ,J2=101.2
% Q=diag([2 2 0 0 50 50]),p=2,N=5,Tp=500 --> J= 174.9 ,J2=100.4
% Q=diag([2 2 0 0 50 50]),p=1,N=5,Tp=400 --> J= 600, J2=700

%% AJUSTE DE p
% Q=diag([2 2 0 0 50 50]),p=2,N=5,Tp=500 --> J= 174.9 ,J2=100.4
% Q=diag([2 2 0 0 50 50]),p=1.75,N=5,Tp=500 --> J= 151.8 , J2=77.82
% Q=diag([2 2 0 0 50 50]),p=1.5,N=5,Tp=500 --> J= 160, J2=83
% Q=diag([2 2 0 0 50 50]),p=1,N=5,Tp=500 --> J= 171.1 ,J2=84,1

%% AJUSTE DE Q
% Q=diag([2 2 0 0 50 50]),p=1.75,N=5,Tp=500 --> J= 151.8 , J2=77.82
% Q=diag([2 2 0 0 100 100]),p=1.75,N=5,Tp=500 --> J= 153.7 , J2=80.7
% Q=diag([2 2 0 0 200 200]),p=1.75,N=5,Tp=500 --> J= 154.8 , J2=82
% Q=diag([20 20 0 0 200 200]),p=1.75,N=5,Tp=500 --> J= 170 , J2=97 (top)
% Q=diag([50 50 0 0 200 200]),p=1.75,N=5,Tp=500 --> J= 180 , J2=102 
%% AJUSTE DE N
% Q=diag([20 20 0 0 200 200]),p=1.75,N=5,Tp=500 --> J= 170 , J2=97 (top)
% Q=diag([20 20 0 0 200 200]),p=1.75,N=3,Tp=500 --> J= 163 , J2=90 
% Q=diag([20 20 0 0 200 200]),p=1.75,N=3,Tp=500 --> J= 174 , J2=100 
