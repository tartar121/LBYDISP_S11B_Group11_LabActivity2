% === exer_6_4.m - Exercise 6.4: Noise Reduction via Convolution with
% Impulse Train ==

clear; clc; clf;

% --- Signal Generation (from script_6_1 / Example 6.2) ---
x1 = randn(1, 200);          % random noise signal
x = -5:10/39:5;              % single cycle: ramp
x = [x, x, x, x, x];        % periodic ramp signal 
x2 = x + 0.5 * x1;          % noisy periodic signal

% a.) Create and Stem-plot the Discrete-Time Impulse Train ---

% The ramp period is 40 samples (based from -5:10/39:5 )
T = 40;  % period of the ramp signal

% Create impulse train long enough to cover convolution output (400
% samples)
N_imp = 400;                            % length of impulse train
h = zeros(1, N_imp);                    % initialize to zero
h(1:T:end) = 1;                         % place impulses every T=40 samples

figure(1);
stem(0:N_imp-1, h, 'filled');
title('Impulse Train');
xlabel('n (samples)');
ylabel('Amplitude');
xlim([0 N_imp-1]);

% b.) Convolve x2(n) with the Impulse Train, Plot Middle 200 Samples ---

y = conv(x2, h);   % convolution of noisy periodic signal with impulse train

% Extract the middle 200 samples of y
total_len = length(y);              
mid_start = floor((total_len - 200) / 2) + 1;  % starting index
mid_end   = mid_start + 199;                    % ending index

y_mid = y(mid_start:mid_end);       % middle 200 samples

figure(2);
plot(0:199, y_mid);
title('Middle 200 Samples of Convolution Output (Noise Reduced Signal)');
xlabel('n (samples)');
ylabel('Amplitude');