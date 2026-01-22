function signal = exer_2_2(samples_per_cycle)
% Function for Exercise 2.2
% Generates and plots a 5-cycle sawtooth signal from 0 to 1.
% Input: samples_per_cycle (e.g., 10)
% Output: signal vector

% 1. Create one cycle 
one_cycle = linspace(0, 1, samples_per_cycle);

% 2. Concatenate for 5 cycles
y = repmat(one_cycle, 1, 5);

% 3. Create the time index
n = 0:length(y)-1;

% 4. Plot the signal
stem(n, y);
xlabel('Time index, n');
ylabel('Amplitude');
title(['Sawtooth Signal (' num2str(samples_per_cycle) ')']);

% Set Y-axis limits strictly from 0 to 1.2 for a better view
xlim([0 50])

ylim([0 1.2]); 

% Return the output
signal = y;

end