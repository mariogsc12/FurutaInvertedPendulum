function dxdt = pendulumCT0(x, u,Par)
% Parámetros

% qube2_rotpen_param;
Rm = Par(1);
km = Par(2);
r = Par(3);
Jr = Par(4);
br = Par(5);
mp = Par(6);
l = Par(7);
Jp = Par(8);
bp = Par(9);
g = Par(10);

% Definición de los estados

%theta=x(1);
alpha = x(2);
theta_dot = x(3);
alpha_dot = x(4);

% u
Vm = u;
% Salidas
s=sin(alpha);
c=cos(alpha);
Den = Jr*Jp + Jp*s^2 - mp^2*r^2*l^2*c^2;
Aaux=(br+km*km/Rm);
Baux=(Jr+Jp*s^2);


theta_ddot=((1/Den)*(km*Jp*Vm/Rm - Aaux*Jp*theta_dot + mp^2*l^2*g*r*s*c - s*c^2*mp*l*r*theta_dot^2 + bp*mp*l*r*c*alpha_dot - 2*Jp^2*s*c*theta_dot*alpha_dot + mp*l*r*Jp*s*alpha_dot^2));
alpha_ddot=((-1/Den)*(km*mp*l*r*c*Vm/Rm - Aaux*mp*l*r*c*theta_dot + bp*Baux*alpha_dot + Baux*mp*g*l*s - Baux*Jp*s*c*theta_dot^2 - 2*Jp*mp*l*r*s*c^2*theta_dot*alpha_dot + mp^2*l^2*r^2*c*s*alpha_dot^2));

dxdt = [theta_dot;alpha_dot;theta_ddot;alpha_ddot];
end