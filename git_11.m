clear;
clc;

t = 0:0.01:40;
y = exp(-0.04*t).*(sin(4*t)+0.6*sin(9*t));
u = 1.6*exp(-0.04*t);
l = -1.6*exp(-0.04*t);
figure
plot(t,y)
hold on
plot(t,u)
plot(t,l)
xlabel('t')
ylabel('y(t)')
title('plot')
legend('y(t)','u(t)','l(t)')
grid on
hold off

figure
semilogy(t,abs(y))
xlabel('t')
ylabel('|y(t)|')
title('semilogy')
grid on

disp(u(1))
disp(u(end))