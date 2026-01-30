% Exercise 3.3 - Guided Solution
% This script demonstrates how to generate and visualize discrete-time signals.

clc; clear; close all; 

% SECTION 1: Defining the Time Domain
% Discrete signals are defined over integer indices. 
% We create a vector 'n' representing time samples from 0 to 40.
n = 0:40; 

% SECTION 2: Generating the Signals
% Signal 1: Constant Amplitude Cosine
% The pattern requires a specific frequency to match the staggered peaks.
% f = 3/14 results in approx 0.214 cycles/sample.
f_seq1 = 3/14; 
y_top = cos(2 * pi * f_seq1 * n);

% Signal 2: Damped (Decaying) Cosine
% A damped sinusoid is formed by multiplying an exponential envelope with a cosine.
% We define our parameters explicitly for clarity:
A_start = 5;      % Starting amplitude
decay   = 0.9;    % Decay factor (must be < 1 to shrink)
f_seq2  = 0.1;    % Frequency of the oscillation

% Step A: Calculate the envelope (Exponential part)
% NOTE: We use '.^' (element-wise power) so the scalar 'decay' is raised 
% to the power of EACH individual element in vector 'n'.
envelope = A_start * (decay .^ n); 

% Step B: Calculate the oscillation (Cosine part)
carrier = cos(2 * pi * f_seq2 * n);

% Step C: Combine them
% NOTE: We use '.*' (element-wise multiplication) to multiply the envelope
% value at index 0 with the carrier value at index 0, and so on.
y_bot = envelope .* carrier;


% Visualization
figure(1); % Create a new figure window

% Top Plot Setup
% subplot(2,1,1) divides the window into 2 rows, 1 column, and selects the 1st area.
subplot(2,1,1);
stem(n, y_top, 'LineStyle', '-', 'Marker', 'd', 'MarkerSize', 4, 'MarkerFaceColor', 'b');

% Labeling the axes helps the viewer understand the physical meaning.
title('Signal 1: Undamped Cosine');
xlabel('Sample index (n)'); 
ylabel('Amplitude');
axis([0 40 -1.2 1.2]); % Manually set [xmin xmax ymin ymax] 
grid minor;            % 'minor' adds finer grid lines for easier reading.

% Bottom Plot Setup
subplot(2,1,2); % Select the 2nd area (bottom).
stem(n, y_bot, 'LineStyle', '-', 'Marker', 's', 'MarkerSize', 4, 'MarkerFaceColor', 'r');

title('Signal 2: Exponentially Damped Cosine');
xlabel('Sample index (n)'); 
ylabel('Amplitude');
axis([0 40 -5.5 5.5]); % Adjust y-limits to fit the peak amplitude of 5.
grid minor;
