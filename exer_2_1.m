% Script for Exercise 2.1
% Create 15 samples of 1s
high = [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1]; 

% Create 15 samples of -1s
low = [-1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1]; 

% Add low and high them to make one cycle (30 samples)
cycle = [high, low]; 

% Concatenate for 4 cycles (120 samples) as done like in Fig 2.2
y = [cycle, cycle, cycle, cycle]; 
n = 0:119; % creates the time index

stem(n, y), % plots the signal
xlabel('Time index, n'), % adds x-axis label
ylabel('Amplitude'), % adds y-axis label
title('Discrete-time Square Wave'); % adds title