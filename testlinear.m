x = 1:10;
y3 = [51.972848  106.321202 170.011212 276.449142 281.643304 384.080799 453.381687  517.497182  595.413386   1005.509256];
y3=y3;
plot(x, y3, 'r-o');


hold on
x = 1:10;
plot(x, (276.449142-51.972848)/3.2*x+1,'b');
legend('RGBD')
xticks([1 2 3 4 5 6 7 8 9 10]);
xticklabels({'1K', '2K', '3K', '4K', '5K','6K','7K','8K','9K','10K'});
ylabel('Running time');
xlabel('Number of data samples');
