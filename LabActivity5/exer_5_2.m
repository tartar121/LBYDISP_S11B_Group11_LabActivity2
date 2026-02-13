% Script for Exercise 5.2
% Exercise 5.2 - Convolution Signals
clc; clear; close all;

% Define n range
n = 0:40;

% Compute base signals
x1 = 5*ones(size(n)) - 3*([zeros(1,15), ones(1,26)]); 
x2 = -1*([zeros(1,15), ones(1,26)]);   % Step ramp                  
x3 = (0.95).^n;                                         

% Convolution
y1 = conv(x1, x2);           % y1(n) = x1(n)*x2(n)
y2 = conv(x1, x3);           % y2(n) = x1(n)*x3(n)
y3 = conv(x2, x3);           % y3(n) = x2(n)*x3(n)
y4 = conv(y1, x3);           % Associative Property y1(n)*x3(n)
y5 = conv(x1, y3);           % Associative Property x1(n)*y3(n)
y6 = y1 + y2;                % Distributive Property y1(n)*y2(n)
y7 = conv(x1, (x2 + x3));    % Distributive Property x1(n)*[x2(n)+x3(n)]

% ==== Plot the Given Graphs ==================
figure('Name', 'Exercise 5.2 - Convolution Properties', 'Position', [100, 100, 1200, 1000]);
sgtitle('Exercise 5.2 - Convolution Signals', 'FontSize', 14, 'FontWeight', 'bold');

% Plot x1, x2, x3
subplot(5,2,1), stem(x1), title('x_1(n) = 5u(n) - 3u(n-15)');
subplot(5,2,2), stem(x2), title('x_2(n) = -u(n-15)');
subplot(5,2,3), stem(x3), title('x_3(n) = (0.95)^n');

% Plot Intermediate Results
subplot(5,2,4), stem(y1), title('y_1(n) = x_1(n) * x_2(n)');
subplot(5,2,5), stem(y2), title('y_2(n) = x_1(n) * x_3(n)');
subplot(5,2,6), stem(y3), title('y_3(n) = x_2(n) * x_3(n)');

% Associative Property Comparison
subplot(5,2,7), stem(y4), title('y_4(n) = y_1(n) * x_3(n)');
subplot(5,2,8), stem(y5), title('y_5(n) = x_1(n) * y_3(n)');

% Distributive Property Comparison
subplot(5,2,9), stem(y6), title('y_6(n) = y_1(n) + y_2(n)');
subplot(5,2,10), stem(y7), title('y_7(n) = x_1(n) * [x_2(n) + x_3(n)]');
