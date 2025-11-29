%% ALGORITMOS GENETICOS

n_var=5;
lb=[500 100 700 1 1];
ub=[1000 700 1500 10 50];

% qube2_rotpen_param;

% GA options
PopSize=50;
MaxGenerations=10;
options=gaoptimset('Display','off','Generations',MaxGenerations,'PopulationSize',PopSize,'PlotFcn',@gaplotbestf);
obj=@(param) optimization(param);

% GA command
[param,best]=ga((obj),n_var,[],[],[],[],lb,ub,[],options);

% ---- RESULTADOS (PARAM)-----
% 1 --> 423.2374   16.7444    1.5170    4.2017e-05   27.4277
% 2 --> 333.5507    9.9300    1.0281    5.2594e-06   15.5679
% 3 --> 340.0337   10.4110    4.9909    7.1620e-06   25.2478