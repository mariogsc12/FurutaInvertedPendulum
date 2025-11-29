function J=optimization(param)

kp_theta = param(1);
ki_theta = param(2);
kd_theta = param(3);

kp_alpha=param(4);
kd_alpha=param(5);
ki_alpha=param(6);

assignin('base','kp_theta',kp_theta);
assignin('base','ki_theta',ki_theta);
assignin('base','kd_theta',kd_theta);

assignin('base','kp_alpha',kp_alpha);
assignin('base','ki_alpha',ki_alpha);
assignin('base','kd_alpha',kd_alpha);

sim("PID.slx");

J=cost(end);

end