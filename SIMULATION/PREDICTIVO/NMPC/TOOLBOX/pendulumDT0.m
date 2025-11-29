function xk1 = pendulumDT0(xk, uk, Ts)
%% Modelo discreto del péndulo invertido sobre carro
% Se utiliza la discretización de euler

M = 10;
delta = Ts/M;
xk1 = xk;
for ct=1:M
    xk1 = xk1 + delta*pendulumCT0(xk1,uk);
end

