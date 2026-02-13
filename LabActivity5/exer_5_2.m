% Exercise 5.2 - Convolution Signals

% Define n range
n = 0:40;

% Compute base signals
x1 = 5*ones(size(n)) - 3*([zeros(1,15), ones(1,26)]); 
x2 = -1*([zeros(1,15), ones(1,26)]);   % Step ramp                  
x3 = (0.95).^n;                                         

% Compute derived signals
y1 = x1 .* x2;                    % y1(n) = x1(n)*x2(n)
y2 = x1 .* x3;                    % y2(n) = x1(n)*x3(n)
y3 = x2 .* x3;                    % y3(n) = x2(n)*x3(n)
y4 = y1 .* x3;                    % y4(n) = y1(n)*x3(n)
y5 = x1 .* y3;                    % y5(n) = x1(n)*y3(n)
y6 = y1 + y2;                     % y6(n) = y1(n)*y2(n)
y7 = x1 .* (x2 + x3);             % y7(n) = x1(n)*[x2(n)+x3(n)]

% ==== Plot the Given Graphs ==================

figure('Position', [100, 100, 1200, 1000], 'Scrollable', 'on'); % Configuration to center plots

sgtitle('Exercise 5.2 - Convolution Signals', 'FontSize', 14, 'FontWeight', 'bold') 

% Plot x1(n)
%subplot(5,2,1), stem(n, x1), title('x_1(n) = 5u(n) - 3u(n-15)');

% Plot x2(n)
%subplot(5,2,2), stem(n, x2), title('x_2(n) = -u(n-15)');

% Plot x3(n)
%subplot(5,2,3), stem(n, x3), title('x_3(n) = (0.95)^n');

% Plot y1(n)
%subplot(5,2,4), stem(n, y1), title('y_1(n) = x_1(n) × x_2(n)');

% Plot y2(n)
%subplot(5,2,5), stem(n, y2), title('y_2(n) = x_1(n) × x_3(n)');

% Plot y3(n)
%subplot(5,2,6),stem(n, y3), title('y_3(n) = x_2(n) × x_3(n)');

% Plot y4(n)
subplot(5,2,1), stem(n, y4), title('y_4(n) = y_1(n) × x_3(n)');

% Plot y5(n)
subplot(5,2,2), stem(n, y5), title('y_5(n) = x_1(n) × y_3(n)');

% Plot y6(n)
subplot(5,2,3), stem(n, y6), title('y_6(n) = y_1(n) + y_2(n)');

% Plot y7(n)
subplot(5,2,4), stem(n, y7), title('y_7(n) = x_1(n) × [x_2(n) + x_3(n)]');



