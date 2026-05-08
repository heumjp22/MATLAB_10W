clear;
clc;

n = [50 100 200 400 800 1600];
T = [14 19 30 51 92 170];

figure
subplot(1,3,1)
plot(n,T,'o-')
xlabel('n')
ylabel('T')
title('plot')
grid on
subplot(1,3,2)
semilogx(n,T,'o-')
xlabel('n')
ylabel('T')
title('semilogx')
grid on
subplot(1,3,3)
semilogy(n,T,'o-')
xlabel('n')
ylabel('T')
title('semilogy')
grid on

% 주어진 데이터에서는 일반 plot 그래프가 가장 직선 형태에 가깝게 보인다.