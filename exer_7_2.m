% exer_7_2.m
% Verification of Parseval's Theorem
% Signal: 5-cycle 1-KHz sawtooth, Fs = 10 KHz
clear; clc;

%% 1. Define Signal Parameters
Fs = 10000;          % Sampling frequency (10 KHz)
F = 1000;            % Signal frequency (1 KHz)
Cycles = 5;          % Number of cycles
N = (Fs/F) * Cycles; % Total samples: (10000/1000) * 5 = 50 samples

% Create time vector n
n = 0:N-1;

% Generate the test signal x(n)
x = sawtooth(2*pi*(F/Fs)*n);

%% 2. Left-Hand Side (LHS) Computation
% Formula: sum of x^2(n) from n=0 to N-1
LHS = sum(x.^2);

%% 3. Right-Hand Side (RHS) Computation
X_k = fft(x);

% Formula: (1/N) * sum of |X(k)|^2 from k=0 to N-1
RHS = (1/N) * sum(abs(X_k).^2);

%% 4. Display Results and Verification
fprintf('--- Parseval''s Theorem Verification Results ---\n');
fprintf('Left-Hand Side (Time Domain Energy):      %.4f\n', LHS);
fprintf('Right-Hand Side (Frequency Domain Energy): %.4f\n', RHS);
fprintf('Difference:                               %.4e\n', abs(LHS - RHS));

% Verification logic
if abs(LHS - RHS) < 1e-10
    disp('Status: VERIFIED (LHS is equal to RHS)');
else
    disp('Status: FAILED (Check your computations)');
end

%% 5. Plotting 
subplot(2,1,1);
stem(n, x, 'filled');
title('Time Domain Signal x(n) (1-KHz Sawtooth)');
xlabel('n (samples)'); ylabel('Amplitude'); grid on;

subplot(2,1,2);
stem(n, abs(X_k), 'Color', 'r');
title('Frequency Domain Magnitude |X(k)|');
xlabel('k (frequency bin)'); ylabel('Magnitude'); grid on;