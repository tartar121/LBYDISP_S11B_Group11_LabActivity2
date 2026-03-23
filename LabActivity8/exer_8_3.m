function [r, p, k] = exer_8_3(b, a)
    % Row vectors only
    b = b(:).'; a = a(:).';
    
    % Step 1: Normalize & Get Poles
    b = b / a(1);
    a = a / a(1);
    p = roots(a);
    n = length(p);
    k = []; % Assume proper fraction per instruction

    % Step 2: Evaluate B(z) at each pole (Vectorized)
    % B(p) = b1 + b2*p^-1 + b3*p^-2...
    powers_b = -(0:length(b)-1);
    Bp = (p .^ powers_b) * b.';

  
    % Formula: product of (1 - pj/pi) for all j ~= i
    Pi = p;         % Column
    Pj = p.';       % Row
    Diff_Mat = 1 - (Pj ./ Pi); 
    
    % Replace diagonal zeros with 1 to avoid zero product
    Diff_Mat(logical(eye(n))) = 1;
    Ap = prod(Diff_Mat, 2);

    % Step 4: Final residues
    r = Bp ./ Ap;
    
    % Column format for r and p
    r = r(:); p = p(:);
    
    % Print r, p, and k
    disp('Residues (r):'); disp(r);
    disp('Poles (p):');    disp(p);
    disp('Direct Term (k):'); disp(k);
end