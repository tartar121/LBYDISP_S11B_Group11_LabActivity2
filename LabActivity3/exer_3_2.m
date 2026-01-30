% Script for exercise 3.2.
% Note: Use the formula  x(n) = a^n * u(n)

n = 0:30; % Time Vector 

% Plot 1
de = [zeros(0,30), 0.9.^n];

% Plot 2

gr = [zeros(0,30), 1.2021.^ n];

% Plot 3 (-1 < alpha < 0)

u = ones(size(n)); % Ones function to satisfy u(n)

a3 = -0.8;
de3 = (a3.^n) .* u;


% Plot 4 (alpha < -1) 
a4 = -1.2;
de4 = (a4.^n) .* u;

% Plot the Graph 

subplot(2,2,1), stem(n,de), title('Exponential Decay');
subplot(2,2,2), stem(n,gr), title('Exponential Growth');
subplot(2,2,3), stem(n,de3), title('Exponential Decay Envelope');
subplot (2,2,4), stem(n,de4), title('Exponential Growth Envelope');
