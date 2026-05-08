clear;
clc;

t = 0:0.01:30;
f = exp(-0.12*t).*sin(5*t)+0.3*cos(2*t);
figure
plot(t,f)
xlabel('t')
ylabel('f(t)')
grid on

u = exp(-0.12*t)+0.3;
l = -exp(-0.12*t)-0.3;
idx = find(f(2:end-1) > f(1:end-2) & f(2:end-1)>f(3:end))+1;

figure
plot(t,f)
hold on
plot(t,u)
plot(t,l)
plot(t(idx),f(idx),'o')
xlabel('t')
ylabel('f(t)')
legend('f(t)','u(t)','l(t)','국소 최대값 후보')
grid on

T = [t(idx)' f(idx)'];
disp(T)