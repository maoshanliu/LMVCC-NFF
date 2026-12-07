%% input
tic
clc 
clear all
%% data input
addpath('fun')
addpath('ablation')
addpath('measure')
load('D:\newpaper\newdata\SUNRGBD_fea.mat');
tic
%load ../handwritten.mat
tt1=X{1,1};
tt2=X{2,1};
data{1} = tt1(:,1:1000);
data{2} = tt2(:,1:1000);

 %for p = 1:2
%        data{p} = mapstd(data{p},0,1);
% end
fea=data';

gnd=Y(1:1000,:);
k=max(Y);  %聚类个数
c=10;  %系数矩阵一列有且只有c个非零值  ？？？？

lambda1=1;  %超参  原来是1
lambda2=1000;

gamma=50/1000;  % 字典选取参数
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