function J=optimization(param)

c1 = param(1);
c2 = param(2);
kp = param(3);
ki = param(4);
kd = param(5);

assignin('base','c1',c1);
assignin('base','c2',c2);
assignin('base','kp',kp);
assignin('base','ki',ki);
assignin('base','kd',kd);

disp(param);

sim("SMC2.slx");

J=cost(end);

end