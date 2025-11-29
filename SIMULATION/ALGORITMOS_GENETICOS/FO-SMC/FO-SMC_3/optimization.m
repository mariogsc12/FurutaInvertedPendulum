function J=optimization(param)

c = param(1);
eta = param(2);
k = param(3);

assignin('base','c',c);
assignin('base','eta',eta);
assignin('base','k',k);

disp(param);

sim("SMC3.slx");

J=cost(end);

end