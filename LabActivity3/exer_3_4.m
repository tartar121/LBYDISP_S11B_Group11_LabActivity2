% Script for Exercise 3.4

clear; clf; Fs = 8000;
n = 0:200;
x= 5.* cos(2*pi*(200/Fs)*n);
hold on;
y = x(1:25:end);
z= interp(y,25);
plot(n,x(1:201), n, z(1:201), ':r'),
stem(0:25:8*25,y(1:9), 'k')
legend('Orginal Signal', 'Reconstructed Signal')
hold off