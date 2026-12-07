%% input
tic
clc 
clear all
%% data input
addpath('fun')
%load('C:\Users\lms1992\Desktop\newpaper\newdata\uci-digit.mat');

load('C:\Users\lms1992\Desktop\newpaper\newdata\cora_formated.mat');

%load ../handwritten.mat
data{1} = fea{1,1}';
data{2} = fea{2,1}';   
%data{3} = mfeat_kar';
for p = 1:2
        data{p} = mapstd(data{p},0,4);
end
    
fea=data';


gnd=gnd;
k=max(gnd);  %聚类个数
c=10;  %系数矩阵一列有且只有c个非零值  ？？？？

lambda1=1;  %超参 
lambda2=.01;

gamma=0.05;  % 字典选取参数
%len = length(gamma);

for ii=1:1                                                                                       
[idx,Z] = LAPINnormaori(fea,k,c,lambda1,lambda2,gamma,gnd);
%result1 = ClusteringMeasure(y2, gnd);
result_idx1 = Clustering8Measure(gnd,idx);
%NMIi(ii)= nmi(gnd, idx);
ACCi(ii)=result_idx1(7);
nmii(ii)=result_idx1(4);
ffcscore(ii)=result_idx1(1);
arrr(ii)=result_idx1(5);
    
end

1-mean(ACCi)
1-median(ACCi)

mean(nmii)
median(nmii)

mean(ffcscore)
median(ffcscore)

mean(arrr)
median(arrr)
% save result_toy_LAPIN_0812_1.mat Result Result_idx