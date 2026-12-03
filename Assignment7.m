clc;
clear;
f = @(x)-(x-3)^2+10; 	%Evaluation function

%initaial state 
current = 0;
step = 1;

while true

    %current value function 
    current_value = f(current);

    %generate neighbours
    neighbours = [current-1, current+1];
    values = [f(neighbours(1)), f(neighbours(2))];

    %Display current state 
    fprintf("Step %d\n",step);
    fprintf("Current State: x = %d , f(x) = %.2f\n", current, current_value);
    fprintf("Neighbour x = %d , f(x) = %.2f\n", neighbours(1), values(1));
    fprintf("Neighbour x = %d , f(x) = %.2f\n", neighbours(2), values(2));

    % Find best neighbours 
    [best_value, idx]= max(values);

    if best_value > current_value;
        current = neighbours(idx);
        disp("Moving to the Best neighbour (steepest Ascent)")
    else
        disp("No better neighbour found")
        disp("Local Optimum RFeached")
        break;
    end
    step = step + 1;
end
fprintf("\nFinal State: x = %d , f(x) = %.2f\n",current, f(current));
