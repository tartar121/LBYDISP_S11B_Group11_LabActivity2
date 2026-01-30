
% Script for Example 3.1.

M = input('Enter boundary number: ');
  if ~isnumeric(M)
      error("Lower bound must be a valid number");
  end
n = -M:M;
delta = [zeros(1,M), 1, zeros(1,M)]; % Unit Sample Sequence
stem(n, delta); % Plots the Signal
xlabel('Time Index, n');
ylabel('Amplitude');
title('Unit Sample Sequence');
