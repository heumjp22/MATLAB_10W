clear;
clc;

epoch = [1 2 5 10 20 50 100 200];
loss = [3.1 2.4 1.7 1.2 0.83 0.36 0.14 0.06];

figure
plot(epoch,loss,'o-')
xlabel('epoch')
ylabel('loss')
title('plot')
grid on

figure
semilogy(epoch,loss,'o-')
xlabel('epoch')
ylabel('loss')
title('semilogy')
grid on

r = loss(2:end)./loss(1:end-1)
mean_r = mean(r)

% 모든 r 값이 1보다 작으므로 loss는 매 구간 감소한다.
% 또한 mean_r = 0.5902 < 1 이므로 전반적으로 감소한다고 판단할 수 있다.