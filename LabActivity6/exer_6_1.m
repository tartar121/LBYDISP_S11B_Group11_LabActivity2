% Script for Exercise 6.1 (modified func_6_1.m)
% Make sure to use clc; clear; close all; in command window
function [r12_true] = exer_6_1(x1, x2)
    % N = sequence length (assuming equal length inputs)
    N = length(x1); 
    
    % Raw correlation
    r12_raw = zeros(1, N);
    
    % Compute raw correlation sequence 
    for j = 0:N-1
        % Formula based on length-normalized correlation 
        r12_raw(j+1) = (1/N) * sum(x1(1:N-j) .* x2((j+1):N));
    end
    
    % Compute end-effect-corrected correlation sequence (True Correlation)
    r12_true = zeros(1, N);
    for j = 0:N-1
        % Formula: r12_me = r12(j) + (j/N) * r12(0) 
        r12_true(j+1) = r12_raw(j+1) + (j/N) * r12_raw(1); 
    end
end
