

% Define the time range
n = 0:119;

% Create a triangular input signal that repeats every 40 samples
x = 10 - abs(mod(n,40) - 20);

% Echo system: y(n) = x(n) + 0.5x(n-15) - 0.25x(n-30)
b = [1, zeros(1,14), 0.5, zeros(1,14), -0.25];
a = 1;

% Compute the output signal
y = filter(b, a, x);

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