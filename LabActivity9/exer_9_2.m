% Script for Exercise 9.2 
clc;
clear;
close all;

%% exer_9_2.m
% FIR Bandpass Filter using Window Method (Manual Implementation)

%% GIVEN VALUES
Fs = 8000;        % sampling rate
f1 = 2400;        % lower cutoff frequency
f2 = 3700;        % upper cutoff frequency
TB = 400;         % transition band

%% Normalize frequencies
fc1 = f1/Fs;
fc2 = f2/Fs;

w1 = 2*pi*fc1;
w2 = 2*pi*fc2;

%% Choose window
% Based on specs (As ≥ 40 dB), Hamming is a good choice
disp('Using HAMMING window');

%% Compute filter order
delta_f = TB/Fs;
M = ceil((6.6*pi)/(2*pi*delta_f));   % formula for Hamming

% Make sure order is even (Type-I FIR requirement)
if mod(M,2) ~= 0
    M = M + 1;
end

L = M + 1;   % total number of coefficients

%% Index centered at zero
n = 0:M;
alpha = M/2;

%% Ideal bandpass impulse response
hd = (sin(w2*(n-alpha)) - sin(w1*(n-alpha))) ./ (pi*(n-alpha));

% Fix division by zero at center
hd(n==alpha) = (w2 - w1)/pi;

%% Hamming window
w = 0.54 - 0.46*cos(2*pi*n/M);

%% Final filter coefficients
h = hd .* w;

%% Display middle 9 coefficients (required)
mid = floor(L/2);
disp('Middle 9 coefficients:');
disp(h(mid-4:mid+4));

%% =========================
%% PLOTS (ONLY 2 REQUIRED)
%% =========================

%% Impulse Response
figure;
stem(n-alpha, h, 'filled');
title('Impulse Response');
xlabel('n');
ylabel('h(n)');
grid on;

%% Frequency Response (Magnitude only)
[H,f] = freqz(h,1,1024,Fs);

figure;
plot(f, abs(H));
title('Frequency Response (Magnitude)');
xlabel('Frequency (Hz)');
ylabel('|H(f)|');
grid on;
