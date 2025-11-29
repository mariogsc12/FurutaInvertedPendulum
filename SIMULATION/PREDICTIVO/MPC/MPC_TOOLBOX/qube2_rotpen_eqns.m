qube2_rotpen_param;
% Find Total Inertia
Jt = Jp*(Jr+mp*r^2) - mp^2*r^2*l^2;
% State Space Representation
A = [0 0 1 0;
     0 0 0 1;
     0 mp^2*l^2*r*g/Jt  -br*Jp/Jt   -mp*l*r*bp/Jt 
     0  (Jr+mp*r^2)*mp*g*l/Jt    -mp*l*r*br/Jt   -(Jr+mp*r^2)*bp/Jt];
B = [0; 0; Jp/Jt; mp*l*r/Jt];
C = [1 0 0 0;0 1 0 0];
D = zeros(2,1);
% Add actuator dynamics
A(3,3) = A(3,3) - km*km/Rm*B(3);
A(4,3) = A(4,3) - km*km/Rm*B(4);
B = km * B / Rm;


%% STATE SPACE DOWNWARD POSITION (MARIO MODEL)

Jt = Jp*(Jr+mp*r^2) - mp^2*r^2*l^2;
% State Space Representation
Ad = [0 0 1 0;
     0 0 0 1;
     0 mp^2*l^2*r*g/Jt  -Jp*(br+km^2/Rm)/Jt   mp*l*r*bp/Jt 
     0  -(Jr+mp*r^2)*mp*g*l/Jt    mp*l*r*(br+km^2/Rm)/Jt   -(Jr+mp*r^2)*bp/Jt];

Bd = [0; 0; Jp*km/(Jt*Rm); -mp*l*r*km/(Rm*Jt)];
Cd = eye(4);
Dd = zeros(4,1);