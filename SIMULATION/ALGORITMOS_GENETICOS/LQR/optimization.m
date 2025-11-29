function J=optimization(param)

A = [0     0      1       0;
     0     0      0       1;
     0  55.1525  -4.4462  -0.1816;
     0 168.581   -4.3945  -0.5551];

B = [0;
     0;
     18.3728;
     18.1591];

C = [1 0 0 0];

D = 0;
sys=ss(A,B,C,D);

Q = diag([param(1:4)]);
R=1;

[Klqr, ricatti, closed_loop_poles] = lqr(sys,Q,R,0);


assignin('base','Klqr',Klqr);
sim("LQR_ga.slx");

J=cost(end);

end