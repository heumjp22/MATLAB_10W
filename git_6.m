clear;
clc;

x = -6:0.05:6;
y = -6:0.05:6;

[X,Y] = meshgrid(x,y);
Z = exp(-0.08*(X.^2+Y.^2)).*cos(3*X).*sin(2*Y);

figure
surf(X,Y,Z)
title('Surface Plot')
xlabel('x')
ylabel('y')
zlabel('Z')
grid on

figure
contour(X,Y,Z,30)
title('Contour Plot')
xlabel('x')
ylabel('y')
grid on

[max_Z,idx1] = max(Z(:));
[min_Z,idx2] = min(Z(:));
max_Z
min_Z
[max_row,max_col] = ind2sub(size(Z),idx1);
[min_row,min_col] = ind2sub(size(Z),idx2);

max_X = X(max_row,max_col);
max_Y = Y(max_row,max_col);
min_X = X(min_row,min_col);
min_Y = Y(min_row,min_col);

max_point = [max_X,max_Y]
min_point = [min_X,min_Y]