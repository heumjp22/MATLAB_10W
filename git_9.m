clear;
clc;

x1 = [1;2;4;7;11]
x2 = [3;5;8;12;17]
x3 = [0;1;3;5;9]

theta1 = acosd(dot(x1,x2)/(norm(x1)*norm(x2)))
theta2 = acosd(dot(x1,x3)/(norm(x1)*norm(x3)))
theta3 = acosd(dot(x2,x3)/(norm(x2)*norm(x3)))
theta = [theta1 theta2 theta3]
[min_theta,idx] = min(theta);
min_theta

if idx == 1
    disp('가장 유사한 센서 쌍:')
    disp([1,2])
elseif idx ==2
    disp('가장 유사한 센서 쌍:')
    disp([1 3])
else
    disp('가장 유사한 센서 쌍:')
    disp([2 3])
end