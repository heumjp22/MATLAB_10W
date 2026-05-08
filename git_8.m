clear;
clc;
t = 0:0.01:24;
P = 50+18*sin((pi.*t)./12)+6*cos((pi.*t)./4);

[max_P,idx1] = max(P);
max_P
max_t = t(idx1)
[min_P,idx2] = min(P);
min_P
min_t = t(idx2)

figure
plot(t,P)
hold on
plot(max_t,max_P,'bs')
plot(min_t,min_P,'r*')
xlabel('t')
ylabel('P(t)')
title('하루 전력 사용량')
legend('P(t)','Maximum','Minimum')
grid on
