% Script for Exercise 6.3 (exer_6_3.m)
% function [delay] = exer_6_3(x1, x2)
    % N = sequence length
    N = length(x1); 
    
    % 1. Compute Length-Normalized Cross-Correlation (r12)
    % We use the logic from func_6_1 as requested by the manual
    r12 = zeros(1, N);
    for j = 0:N-1
        r12(j+1) = (1/N) * sum(x1(1:N-j) .* x2((j+1):N));
    end
    
    % 2. Find the peak of the correlation
    % The 'max' function returns the value AND the index (location)
    [max_val, peak_index] = max(r12);
    
    % 3. Compute the delay
    delay = peak_index - 1;
end
