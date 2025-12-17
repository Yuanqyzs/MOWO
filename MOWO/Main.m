%close all;
clear;
clc;
%% Multi-objective problem
TestProblem = 5;
% 1-5 ZDT1\ZDT2\ZDT3\ZDT4\ZDT6
% 6-12 DZDT1-DZDT7
% 13-22 WFG1-WFG10
% 23-32 UF1-UF10
% 33-42 CF1-CF10 (CEC-09)
% 43-46 Kursawe\Poloni\Viennet2\Viennet3
MultiObj = GetFunInfo(TestProblem);
MultiObjFnc = MultiObj.name;

% Parameters
params.Np = 150;        % Population size
params.Nr = 200;        % Repository size
params.maxgen = 200;    % Maximum number of generations

% Algorithms
[x,f] = MOWO(params,MultiObj);

% Metric Value
Obtained_Pareto = f;
if(isfield(MultiObj,'truePF'))
    True_Pareto=MultiObj.truePF;
    RD1=[IGD(Obtained_Pareto,True_Pareto),GD(Obtained_Pareto,True_Pareto),HV(Obtained_Pareto,True_Pareto),DM(Obtained_Pareto,True_Pareto)];
    RD2=[CPF(Obtained_Pareto,True_Pareto),Coverage(Obtained_Pareto,True_Pareto),DeltaP(Obtained_Pareto,True_Pareto),PD(Obtained_Pareto,True_Pareto)];

    disp(['IGD指标:IGD= ' num2str(RD1(1))]);
    disp(['GD指标:GD= ' num2str(RD1(2))]);
    disp(['HV指标:HV= ' num2str(RD1(3))]);
    disp(['DeltaP指标:DeltaP= ' num2str(RD2(3))]);
else
    RD3=Spacing(Obtained_Pareto);
    disp(['Spacing指标:Spacing= ' num2str(RD3)]);
end