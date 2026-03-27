% Script for Exercise 9.3 (exer_9_3.m)
clear; clc; clf;

% Input Specifications
sampling_rate = 8000;    % Fs
target_freq = 1200;      % Notch frequency
width_3dB = 200;         % 3-dB bandwidth

% Calculate the placement angle on the Z-plane
% formula: angle = 2*pi*(f/Fs)
theta_notch = 2 * pi * (target_freq / sampling_rate);

% Zeros
zero_radius = 1; 
zero_points = [zero_radius * (cos(theta_notch) + i*sin(theta_notch)), zero_radius * (cos(-theta_notch) + i*sin(-theta_notch))];

% Poles
% formula: r = 1 - (bw/Fs)*pi
pole_radius = 1 - (width_3dB / sampling_rate) * pi; 
pole_points = [pole_radius * (cos(theta_notch) + i*sin(theta_notch)), pole_radius * (cos(-theta_notch) + i*sin(-theta_notch))];

% Generate coefficients
num_coeffs = real(poly(zero_points)); % 'a' coefficients
den_coeffs = real(poly(pole_points)); % 'b' coefficients

% Visualization
% Pole-Zero Map
figure(1);
zplane(num_coeffs, den_coeffs); 
title('Notch Filter: Pole-Zero Map');

% Frequency Response Plot
figure(2);
freqz(num_coeffs, den_coeffs); 
title('Notch Filter: Frequency Response');

% Output for Questions 9.5 and 9.6
fprintf('Filter Zeros:\n'); disp(zero_points');
fprintf('Filter Poles:\n'); disp(pole_points');
fprintf('Numerator (num_coeffs):\n'); disp(num_coeffs);
fprintf('Denominator (den_coeffs):\n'); disp(den_coeffs);
