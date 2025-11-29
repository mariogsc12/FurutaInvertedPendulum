function J=optimization(param)

kp_theta = param(1);
ki_theta = param(2);
kd_theta = param(3);
lambda_theta = param(4);
mu_theta = param(5);

kp_alpha=param(6);
kd_alpha=param(7);
ki_alpha=param(8);
mu_alpha=param(9);
lambda_alpha=param(10);


assignin('base','kp_theta',kp_theta);
assignin('base','ki_theta',ki_theta);
assignin('base','kd_theta',kd_theta);

assignin('base','kp_alpha',kp_alpha);
assignin('base','ki_alpha',ki_alpha);
assignin('base','kd_alpha',kd_alpha);

assignin('base','lambda_theta',lambda_theta);
assignin('base','mu_theta',mu_theta);

assignin('base','lambda_alpha',lambda_alpha);
assignin('base','mu_alpha',mu_alpha);

sim("FOPID.slx");

J=cost(end);

end