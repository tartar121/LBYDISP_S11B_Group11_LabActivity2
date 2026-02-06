% Script for Exer 4.1. (fliplr)

n = -30:30;
x = [zeros(1,30), 0:30];
y = fliplr(x);


subplot(3,1,1), stem(n,x), 
title('Unit Ramp Sequence');

subplot(3,1,2), stem(n,y),
title('Time-Reversed Unit Ramp Sequence');

