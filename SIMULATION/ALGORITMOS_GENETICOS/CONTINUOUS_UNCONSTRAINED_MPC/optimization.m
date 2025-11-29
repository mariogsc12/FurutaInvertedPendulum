function J=optimization(param)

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
Q=diag([param(1) param(2) param(3) param(4) param(5) param(6)]);
R=1;
p=param(8); % Scaling factor --  affects the response time of a set of Laguerre
N=param(9); % Number of Laguerre parameters for input
N=round(N);
Tp=param(7); % Prediction Horizon
Tp=round(Tp);


%% Cálculo de las ganancias

[Omega,Psi]=cmpc(A,B,p,N,Tp,Q,R);

[Ap1,L1]=lagc(p,N);
Lzerot=zeros(m,N);
Lzerot(1,1:N)=L1';
%Lzerot(2,N+1:N*q)=L2';

K_mpc=Lzerot*(Omega\Psi);

Kx=K_mpc(1,:);
Ky=K_mpc(1,5:6);

assignin('base','Kx',Kx);
assignin('base','Ky',Ky);
sim("mpc2.slx");

J=cost(end);

end