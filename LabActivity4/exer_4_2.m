% Script for Exercise 4.2
n = 0:119; % Define the time range

% Create a triangular input signal that repeats every 40 samples
x = 10 - abs(rem(n,40) - 20);

% Echo system: y(n) = x(n) + 0.5x(n-15) - 0.25x(n-30)
a = [zeros(1,15), x(1:end-15)];
b = [zeros(1,30), x(1:end-30)];
% Compute the output signal
y = x + 0.5*a - 0.25*b;

%  input signal
subplot(2,1,1);
stem(n, x);
title('Input Signal, x(n)');
xlabel('n');
ylabel('Amplitude');
axis([0 120 -10 10]);
yticks([-10 -5 0 5 10]);
grid on;

%  Output Signal
subplot(2,1,2);
stem(n, y);
title('Output Signal, y(n)');
xlabel('n'); ylabel('Amplitude');
yticks([-10 -5 0 5 10]);
grid on;
