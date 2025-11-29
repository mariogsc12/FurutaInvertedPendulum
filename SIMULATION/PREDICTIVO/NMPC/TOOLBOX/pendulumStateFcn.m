function xk1 = pendulumStateFcn(xk, u)
%% Modelo discretizado no lineal en un instante determinado k
uk = u(1);
Ts = u(2);
xk1 = pendulumDT0(xk, uk, Ts);
