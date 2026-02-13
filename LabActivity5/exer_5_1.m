% Script for Exercise 5.1

function y = exer_5_1(x,h)

% Signal lengths
N = length(x);
M = length(h);

% Length of the output signal
length_y = N + M - 1;
y = zeros(1, length_y);

% Convolution process
for i = 1:length_y
    for j = 1:M
        k = i - j + 1;
        
        % Check valid index range for x
        if (k >= 1 && k <= N)
            y(i) = y(i) + x(k) * h(j);
        end
    end
end
