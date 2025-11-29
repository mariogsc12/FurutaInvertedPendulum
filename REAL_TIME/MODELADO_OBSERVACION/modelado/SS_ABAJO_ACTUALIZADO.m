qube2_rotpen_param;
% Find Total Inertia
Jt = Jp*(Jr+mp*r^2) - mp^2*r^2*l^2;
% State Space Representation
A = [0 0 1 0;
     0 0 0 1;
     0 mp^2*l^2*r*g/Jt  -(br*Jp+Jp*kt*km/Rm)/Jt   +mp*l*r*bp/Jt 
     0  -mp*g*l*Jr/Jt    (mp*l*r*br+mp*r*l*kt*km/Rm)/Jt   -Jr*bp/Jt];
B = [0; 0; (Jp*kt/Rm)/Jt; -(mp*l*r*kt/Rm)/Jt];
C = [1 0 0 0;0 1 0 0];
D = [0;0];

