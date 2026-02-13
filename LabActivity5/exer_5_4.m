% Script for Exercise 5.4 (exer_5_4.m)
clc; clear; close all;

% Original signal x(n) has length 80
x = zeros(1, 80);
x(31:50) = rand(1, 20); % Middle 20 samples are random

% Perform convolutions
y2 = conv(x, x);
y3 = conv(y2, x);
y4 = conv(y3, x);

% Hint: Take only the middle 80 samples
% Calculate the middle by looking at the resulting vector size
% and picking the center 80 points for the stem plot.
subplot(2,2,1); stem(x); title('x(n)');
subplot(2,2,2); stem(y2(41:120)); title('x(n)*x(n)');
subplot(2,2,3); stem(y3(81:160)); title('x(n)*x(n)*x(n)');
subplot(2,2,4); stem(y4(121:200)); title('x(n)*x(n)*x(n)*x(n)');
