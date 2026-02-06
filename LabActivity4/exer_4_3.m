% Script for Exercise 4.3 (exer_4_3.m)
n = 0:119;
% Use rem for period (N=40) and abs for the triangle shape
x = 10 - abs(rem(n, 40) - 20); 

% System 1: y1(n) = 1/3 * x(2n+1)
% n1 so no problems with index
% 2*59+1 = 119, n1 ranges from 0 to 59.
n1 = 0:59; 
y1 = (1/3) * x(2*n1 + 1); 

% System 2: y2(n) = x(n) * tanh(1/10 * x(n))
% Use .* for element-wise multiplication like in Example 4.5
y2 = x .* tanh(0.1 * x); 

% Plot original input
subplot(3,1,1);
stem(n, x);
title('Input Signal x(n): Unit Ramp Sequence');
xlabel('n'); ylabel('Amplitude');
axis([0 120 -11 11]);

% Plot System 1
subplot(3,1,2);
stem(n1, y1);
title('Output Signal y1(n) for System 1');
xlabel('n'); ylabel('Amplitude');
axis([0 60 -4 4]);

% Plot System 2
subplot(3,1,3);
stem(n, y2);
title('Output Signal y2(n) for System 2');
xlabel('n'); ylabel('Amplitude');
axis([0 120 -11 11]);
