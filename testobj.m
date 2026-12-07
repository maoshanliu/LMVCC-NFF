 
% % 创建阴影区域
% x_shaded = [[1:15], fliplr([1:15])]; % 翻转数组以便填充阴影区域
% y_shaded = [objv + 0.7, fliplr(objv - 0.7)]; % 稍微扩展Y值以创建阴影效果
% fill(x_shaded, y_shaded, [.8 .8 .8], 'LineStyle', 'none'); % 使用灰色填充阴影区域
% 
% hold on; % 关闭hold状态

 plot([1:15],objv,LineWidth=3,color=[0.1,.1,1])
 hold on
 plot([1:15],objv,'*',LineWidth=3,color=[1,0.1,0.5])
 xlabel('Number of iterations');
 ylabel('Objective function');






