% Script for Exercise 5.3 (exer_5_3.m)
clc; clear; close all; % Clear command window, workspace, and figures
Fs = 8000; % 8 KHz 
n = 0:99;

% a.) Generate 200-Hz discrete-time sinusoid
s = sin(2*pi*200*n/Fs);

% b.) Generate random signal w(n) on interval (-0.3, 0.3)
w = -0.3 + (0.3 - (-0.3)) * rand(1, 100);

% c.) Sum of signals
x = s + w;

% d.) Generate output signal y(n) using given impulse response
h = [0.25, 0.5, 0.75, 1, 0.75, 0.5, 0.25];
y = conv(x, h);

% e.) Generate subplots
subplot(4,1,1); stem(n, s); title('s(n)');
subplot(4,1,2); stem(n, w); title('w(n)');
subplot(4,1,3); stem(n, x); title('x(n)');
subplot(4,1,4); stem(y); title('y(n)');
