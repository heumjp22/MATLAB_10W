clear;
clc;

A = [9 -2 -1;-2 8 -3;-1 -3 10]
b = [15;7;11]
I = A\b
det(A) % det(A)가 579이므로 A는 가역행렬이다
abs(I) 
[max_I,idx] = max(abs(I))