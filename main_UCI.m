%% input
tic
clc 
clear all
%% data input
addpath('fun')
addpath('ablation')
addpath('measure')
load('D:\newpaper\newdata\uci-digit.mat');
tic
%load ../handwritten.mat
data{1} = mfeat_fac';
data{2} = mfeat_fou';   
data{3} = mfeat_kar';
 for p = 1:3
        data{p} = mapstd(data{p},0,1);
 end
fea=data';

gnd=truth;
k=max(gnd);  %聚类个数
c=10;  %系数矩阵一列有且只有c个非零值  ？？？？

lambda1=1;  %超参  原来是1
lambda2=0.001;

gamma=0.05;  % 字典选取参数
%len = length(gamma);

for ii=1:6                                                                                        
[idx,Z] = LAPINnormaori(fea,k,c,lambda1,lambda2,gamma,gnd);
%result1 = ClusteringMeasure(y2, gnd);
result_idx1 = Clustering8Measure(gnd,idx);
toc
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