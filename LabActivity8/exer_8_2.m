% Script for exer_8_2.m

function h = exer_8_2(A, B, N)
    % A: Numerator coefficients
    % B: Denominator coefficients
    % N: Number of samples to compute

    h = zeros(1, N); % Output vector

    % Get lengths of coefficient vectors
    lenA = length(A);
    lenB = length(B);

    % h(1) is n=0 in the manual
    h(1) = A(1)/B(1);

    % Iterate calculation for n=1 to N-1
    for n = 1:N-1
        sum_term = 0;
        % Compute the summation part sum(h(n-i)*b_i)
        for i = 1:n
            if (i+1)<=lenB
                % To make sure we don't exceed the length of denominator
                % vector B
                sum_term = sum_term + h(n-i+1) * B(i+1);
            end
        end
        % Get a_n if it exists, otherwise it is 0
        if (n+1) <= lenA
            an = A(n+1);
        else
            an=0;
        end
        
        % Apply the recursive formula
        h(n+1) = (an - sum_term)/B(1);
    end

    % Transpose to column vector to match impz output style
    h = h';
end