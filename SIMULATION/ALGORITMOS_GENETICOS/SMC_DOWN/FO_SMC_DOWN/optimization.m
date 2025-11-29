function J=optimization(param)

lambda1 = param(1);
K = param(2);
W = param(3);
mu = param(4);

assignin('base','lambda1',lambda1);
assignin('base','K',K);
assignin('base','W',W);
assignin('base','mu',mu);

sim("FO_SMC.slx");

J=cost(end);

end