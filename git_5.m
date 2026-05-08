clear;
clc;

A = [5 2 -1;-2 6 3;1 -1 7]
b = [8;5;12]
x1 = inv(A)*b
x2 = A\b
difference = x1-x2
% difference가 매우 작으므로 두 방법의 결과는 거의 동일하다.
det(A)