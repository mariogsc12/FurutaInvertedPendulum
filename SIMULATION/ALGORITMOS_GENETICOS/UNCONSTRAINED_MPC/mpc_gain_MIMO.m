% CÁLCULO DE LAS GANANCIAS DE UN MPC SIN RESTRICCIONES (SIMO)
% MARIO GÓMEZ SÁNCHEZ-CELEMÍN

function [Kx,Ky]=mpc_gain(Am,Bm,Cm,Np,Nc,lambda,delta)

%% 1. Se crea el espacio de estados aumentado
n = size(Am,1);    % Número de estados
q=size(Cm,1);      % Número de salidas
m=size(Bm,2);      % Número de entradas

Onxq = zeros(n,q); % Número de ceros para completar la matriz aumentada
I=eye(q);          % Matriz identidad para completar la matriz aumentada

% Espacio de estados aumentado
A = [Am Onxq; Cm*Am eye(size(Cm, 1))];
B = [Bm; Cm*Bm];
C = [Onxq' I];


%% 2. Se crean las matrices de ponderación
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

% Matriz de Ponderación de la salida
for fila=1:q
    Qd(fila,fila)=delta(1,fila);
end
% for fila=q+1:q*Np
%     for Nout=1:q
%         if mod(fila,q) == q-Nout    
%             Qd(fila,fila) = delta(1,Nout);
%             break
%         end
%     end
% end

for fila=1:q*Np
    for Nout=1:q
        if fila<Nout*Np
            Qd(fila,fila) = delta(1,Nout);
            break
        end
    end
end
Qd(q*Np,q*Np) = delta(1,q);

%% 3. Calculo de las matrices H y F
F(1:q,:)=C*A;     % Calculo del vetor F

for fila = q+1:q:Np*q
    if mod(fila-1,q) == 0
        F(fila:fila+q-1,:) = F(fila-q:fila-1,:) * A;  % Aumentar el índice de A en F
    end
end

v = F * B;                  % Multiplicación por B para obtener la primera columna de G
H = zeros(q*Np, Nc*m);        % Crear la matriz G de ceros
H(q+1:end,1:m)=v(1:end-q,1:m);
H(1:q,1:m)=C*B;
j=q;
% Expansión horizontal de la matriz G
for i = m+1:m:Nc*m                           % Desde la segunda columna hasta Nc
    j=j+q;
    H(j-1:j-1+q-1,i:i+m-1)=C*B;
    H(j-1+q:end,i:i+m-1) = F(1:end-j,:)*B; % Rellenar la primera parte de la columna con el vector v
end



%% 4. Cálculo de las ganancias
sol=(H'*Qd*H+Ql);
Mn = inv(sol) * H' * Qd;

auxMatrix = zeros(m, Nc*m);auxMatrix(:, 1:m) = eye(m);

Kx = auxMatrix*Mn*F;
Ky= (Kx(1,end-q+1:end));


