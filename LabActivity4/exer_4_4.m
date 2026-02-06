% Exercise 4.4 (Sinusoidal Scaling)

% Define time range 

n = 0:30;

% Do unit ramp (x1(n) and x2(n))
x1 = ones(size(n));

% Assume 2pi completes one cycle (n = 10)  
x2 = sin(pi * n / 10); 

% Plot x1(n) and x2(n) 
figure(1); % Displays the first figure

% x1 plot
subplot(2,1,1), stem(n, x1), title('Input Signal x_1(n) - Unit Step Sequence');
grid on 

% x2 plot
subplot(2,1,2)
subplot(2,1,2), stem(n, x2), title('Input Signal x_2(n) - Sinusoid (Period = 10)');
grid on;

% Compute for y3A(n) and y4A(n) from System A

y1A = 2 * x1;
y2A = 2 * x2;

y3A = y1A + y2A;

% Compute for y4

y4A = 2 * (x1 + x2); 

% Plot y3 and y4

figure(2); % Displays the first figure

% y3A plot
subplot(2,1,1), stem(n, y3A), title('System A: y3 = 2*y1 + 2*y2');
grid on 

% y4A plot
subplot(2,1,2)
subplot(2,1,2), stem(n, y4A), title('System A: 2 * (y1 + y2)');
grid on;

% Compute for y3B(n) and y4B(n) from System B

y1B = power(x1,2); 
y2B = power(x2,2); 

y3B = y1B + y2B;

% Compute for y4B

y4B = power((x1 + x2),2);


% y3B plot
figure(3);
subplot(2,1,1), stem(n, y3B), title('System B: y3 = y1 ^2 + y2 ^2');
axis([-1 31 -1 3]);
grid on 

% y4B plot
subplot(2,1,2)
subplot(2,1,2), stem(n, y4B), title('System B: y4 = (y1 + y2) ^2');
axis([-1 31 -1 4]);
grid on;
