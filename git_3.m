clear;
clc;

A = [7 2 1;2 6 -2;1 -2 5];
[V,D] = eig(A)
lambda = diag(D)
[max_lambda,idx] = max(lambda)
v = V(:,idx)
v_unit = v / norm(v)

A*v - max_lambda*v