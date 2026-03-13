
clear; clc; close all;

%% 1. Parameters
Fs = 24000;          % 24 kHz
w_rad = 600 * pi;    % Omega in rad/s
n = (0:149)';        % Time index (Column Vector, 150x1)
t = n / Fs;          % Discrete time points

% Base argument for the trig functions: (w * n / Fs)

base_arg = w_rad * t; 

% k_vec is a row vector.
% result = sum over k of (1/k * sin(k * base_arg))
calc_x = @(k_vec) (sin(base_arg * k_vec) * (1./k_vec)');
calc_y = @(k_vec) (cos(base_arg * k_vec) * (1./k_vec)');

%%  Computations
% a.) x(n), k = 1:5
xa = calc_x(1:5);

% b.) x(n), k = 1,3,5,7,9
xb = calc_x(1:2:9);

% c.) x(n), k = 1:29
xc = calc_x(1:29);

% d.) x(n), k = 1,3,5,...,29
xd = calc_x(1:2:29);

% e.) y(n), k = 1:29
ye = calc_y(1:29);

% f.) z(n) = x(n) + y(n), k = 1,3,5,...,29
xf_temp = calc_x(1:2:29);
yf_temp = calc_y(1:2:29);
zf = xf_temp + yf_temp;

%%  Plotting
figure('Name', 'Exercise 7.3: Sum of Sinusoids');

subplot(3,2,1); plot(n, xa); title('a) x(n), k=1:5'); grid on;
subplot(3,2,2); plot(n, xb); title('b) x(n), k=1,3,5,7,9'); grid on;
subplot(3,2,3); plot(n, xc); title('c) x(n), k=1:29'); grid on;
subplot(3,2,4); plot(n, xd); title('d) x(n), k=1:2:29'); grid on;
subplot(3,2,5); plot(n, ye); title('e) y(n), k=1:29'); grid on;
subplot(3,2,6); plot(n, zf); title('f) z(n)=x(n)+y(n), k=1:2:29'); grid on;

% Add overall labels
for i = 1:6
    subplot(3,2,i); xlabel('n'); ylabel('Amplitude');
end