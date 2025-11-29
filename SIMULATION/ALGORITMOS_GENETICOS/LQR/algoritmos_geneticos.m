%% ALGORITMOS GENETICOS

n_var=4;
lb=[1 1 0.01 0.01];
ub=[10 10 1 1];

% qube2_rotpen_param;

% GA options
PopSize=20;
MaxGenerations=10;
options=gaoptimset('Display','off','Generations',MaxGenerations,'PopulationSize',PopSize,'PlotFcn',@gaplotbestf);
obj=@(param) optimization(param);

% GA command
[param,best]=ga((obj),n_var,[],[],[],[],lb,ub,[],options);

% Q=[10 10 1 1], J=4.3
% Q=  [1.9304    5.4014    0.1019    0.1062], J=3.1398