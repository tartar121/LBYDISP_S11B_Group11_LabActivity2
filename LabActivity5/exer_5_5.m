% Exercise 5.5

function x = exer_5_5(y, h)
N = length(y);
M = length(h);
% Length of recovered input signal
length_x = N - M + 1;
x = zeros(1, length_x);
for n = 1:length_x
   acc = y(n);     % Initialize with current output sample
  
   for k = 2:M
       if (n - k + 1) >= 1
           acc = acc - h(k) * x(n - k + 1);
       end
   end
  
   % Solve for current input sample
   x(n) = acc / h(1);
end
end
