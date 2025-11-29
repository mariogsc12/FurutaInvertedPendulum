function J=optimization(param)

lambda1 = param(1);
lambda2 = param(2);
k1 = param(3);
k2 = param(4);
phi1 = param(5);
phi2 = param(6);
alpha = param(7);




assignin('base','lambda1',lambda1);
assignin('base','lambda2',lambda2);
assignin('base','k1',k1);
assignin('base','k2',k2);
assignin('base','phi1',phi1);
assignin('base','phi2',phi2);
assignin('base','alpha',alpha);

disp(param);

sim("SMC_.slx");

J=cost(end);

end