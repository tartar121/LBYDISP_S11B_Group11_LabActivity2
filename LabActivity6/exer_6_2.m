% Script for Exercise 6.2 (modified func_6_1.m)
% Computes correlation coefficients rho_12(j) with end-effect correction
function [rho12] = exer_6_2(x1, x2)
   % N = sequence length
   N = length(x1);
  
   % 1. Compute Raw Autocorrelations for normalization (r11(0) and r22(0))
   % This represents the "energy" of each signal at zero lag
   r11_0 = (1/N) * sum(x1 .* x1);
   r22_0 = (1/N) * sum(x2 .* x2);
  
   % 2. Compute Raw Cross-Correlation (r12_raw)
   r12_raw = zeros(1, N);
   for j = 0:N-1
       r12_raw(j+1) = (1/N) * sum(x1(1:N-j) .* x2((j+1):N));
   end
  
   % 3. Compute Correlation Coefficients (rho12)
   % Normalizing by the square root of the product of zero-lag autocorrelations
   rho12 = r12_raw / sqrt(r11_0 * r22_0);
end
