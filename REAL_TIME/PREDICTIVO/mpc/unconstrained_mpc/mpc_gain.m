function [Kx,Ky]=mpc_gain(Am,Bm,Cm,Np,Nc,lambda,delta)

%% Se crean las matrices de ponderación
Qlambda=eye(Nc)*lambda;  % Pondera el error de la salida 
Qdelta=eye(Np)*delta;   % Pondera el incremento de control

%% Se crea el espacio de estados aumentado
sizeAm=size(Am);
Om=zeros(1,sizeAm(1)); % Numero de ceros para completar la matriz aumentada
% Espacio de estados
A=[Am Om';Cm*Am 1];
B=[Bm;Cm*Bm];
C=[Om 1];

%% Calculo de las matrices G y F
h(1,:)=C;         % Auxiliar para calcular phi
F(1,:)=C*A;       % Calculo del

for i=2:Np
    h(i,:)=h(i-1,:)*A;      % Se va aumentando el indice de A
    F(i,:)= F(i-1,:)*A;     % Voy aumentando el indice de A
end

v=h*B;                  % Multiplico por B para obtener la primera columna de phi
phi=zeros(Np,Nc);       % Creo la Matriz G
phi(:,1)=h*B;           % Coloco los datos en la matriz phi
for i=2:Nc
    phi(:,i)=[zeros(i-1,1);v(1:Np-i+1,1)]; % Expando en toda la Matriz
end

%% Cálculo de las ganancias
Kx = inv(phi'*Qdelta*phi+Qlambda)*phi'*Qdelta*F; 
Kx = Kx(1,:);          % Se coge solo la primera fila
Ky= inv(phi'*Qdelta*phi+Qlambda)*phi'*Qdelta*ones(1,Np)'; 
Ky=Ky(1);              % Se coge solo el primer término
