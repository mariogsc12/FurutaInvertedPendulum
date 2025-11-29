function dxdt = pendulumCT0(x, u,Par)
% Parámetros

% qube2_rotpen_param;
Rm = 8.4;
kt = 0.042;
km = 0.042;
r = 0.085;
mr=0.0950;
Jr = (mr*r^2)/3;
br = 1e-3; 
mp = 0.024;
Lp = 0.129;
l = Lp/2;
Jp = (mp*Lp^2)/3;
bp = 5e-5; 
g = 9.81;


% Definición de los estados

%theta=x(1);
alpha = x(2);
theta_dot = x(3);
alpha_dot = x(4);

% u
Vm = u;

tau=km*(Vm-km*theta_dot)/Rm;


%% --
% Variables auxiliares
Jt=Jp*(Jr+mp*r^2 + Jp*sin(alpha)^2) - (mp*l*r*cos(alpha))^2;


% theta_ddot=((1/Jt)*(mp*r*l*cos(alpha)^2*sin(alpha)*theta_dot^2 + mp^2*r*g*l^2*cos(alpha)*sin(alpha) - mp*r*l*bp*cos(alpha)*alpha_dot - 2*Jp^2*sin(alpha)*cos(alpha)*alpha_dot*theta_dot - mp*r*l*sin(alpha)*Jp*alpha_dot^2 - Jp*(br+km*kt/Rm)*theta_dot +km*Jp*Vm/Rm));
% alpha_ddot=((1/Jt)*(Aux*Jp*sin(alpha)*cos(alpha)*theta_dot^2 + mp*g*l*Aux*sin(alpha) + bp*Aux*alpha_dot - 2*Jp*mp*r*l*sin(alpha)*cos(alpha)^2*theta_dot*alpha_dot - mp^2*r^2*l^2*cos(alpha)*sin(alpha)*alpha_dot + kt*mp*r*l*cos(alpha)*Vm/Rm - mp*r*l*cos(alpha)*(br+km*kt/Rm)*theta_dot));

theta_ddot=(1/Jt)*(Jp*(tau - br*theta_dot - 2*Jp*sin(alpha)*cos(alpha)*theta_dot*alpha_dot - mp*r*l*sin(alpha)*alpha_dot^2) + mp*r*l*cos(alpha)*(-bp*alpha_dot + Jp*sin(alpha)*cos(alpha)*theta_dot^2 + mp*g*l*sin(alpha)));
alpha_ddot=(1/Jt)*(mp*r*l*cos(alpha)*(tau - br*theta_dot - 2*Jp*sin(alpha)*cos(alpha)*theta_dot*alpha_dot - mp*r*l*sin(alpha)*alpha_dot^2) + (Jr+mp*r^2 + Jp*sin(alpha)^2)*(-bp*alpha_dot + Jp*sin(alpha)*cos(alpha)*theta_dot^2 + mp*g*l*sin(alpha)));


dxdt = [theta_dot;alpha_dot;theta_ddot;alpha_ddot];
end