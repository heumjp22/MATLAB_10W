clear;
clc;

x = -5:0.05:5;
y = -5:0.05:5;

[X,Y] = meshgrid(x,y);

Z = sin(X.*Y)./(1+X.^2+Y.^2);

figure
mesh(X,Y,Z)
grid on

figure
contour(X,Y,Z,25)
grid on

[max_abs_Z,idx] = max(abs(Z(:)));
[row,col] = ind2sub(size(Z),idx);

max_X = X(row,col);
max_Y = Y(row,col);

disp(max_abs_Z)
disp([max_X max_Y])