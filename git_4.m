clear;
clc;

X = [2 5 1;4 8 3;6 11 7;9 15 10;13 20 14]
mean_X = mean(X)
X_c = X-mean_X
S = X_c' * X_c
[V,D] = eig(S);
lambda = diag(D)
[max_lambda,idx] = max(lambda);
max_lambda
v = V(:,idx)