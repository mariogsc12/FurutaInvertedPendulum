function J=optimization(param)

A =[         0         0    1.0000         0
         0         0         0    1.0000
         0   55.1525   -4.4462   -0.1816
         0  168.5810   -4.3945   -0.5551];
B = [0;0;18.3728;18.3728];
C = [1 0 0 0];
D=0;

sys=ss(A,B,C,D);

Q = diag([param(1:5)]);
R=3;

[Klqi, ricatti, closed_loop_poles] = lqi(sys,Q,R,0);
disp(param);disp(Klqi);

assignin('base','Klqi',Klqi);
sim("LQI.slx");

J=cost(end);

end