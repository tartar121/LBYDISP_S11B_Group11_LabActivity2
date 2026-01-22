
% Do a fibonnaci sequence in matlab 

function [num] = exer_2_3(n)
    
    num = 0;  % Initialize the number
    
    for i = 1:n  % for loop
        if n == 1 || n == 2
            num = 1;
        else
            num = exer_2_3(n-1) + exer_2_3(n-2);
        end
    end
end
