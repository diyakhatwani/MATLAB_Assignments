clc;
clear;

start = 'CBA';
goal = 'ABC';

open = {start};		%open List
parent = containers.Map;	%Stores the previous state 
action = containers.Map;	%Stores which operation was performed

parent(start) = '';		%Initial state has no parent 

step = 1;

while ~isempty(open)

    %Calculate heurisitic for every state in open list 
    h=cellfun(@(x) sum(x ~= goal),open);

    [~,idx] = min(h);	% ~ ignores the actual minimum  value
    % idx stores the position of minimum heuristic 

    s = open{idx};		% Select the best State 
    open(idx) = [];	% Remove selected state from open list 

    %Display current state and its heuristic value 
    fprintf('Step %d: Current State = %s, Heurisitic = %d\n',...
        step,s, sum(s ~= goal));

    step = step + 1;	%Increase step counter

    if strcmp(s,goal)  	% Check Wheather goal state is reached 
        disp('Goal State Reached')
        break;
    end

    for i = 1:length(s)-1 	%checks the adjacent positions that can be swapped
        ns = s;		% Store the previous state 
        % Swap Adjacent letters 
        ns([i i+1]) = ns([i+1 i]);
        if ~isKey(parent,ns)
    		parent(ns) = s;
    		action(ns) = sprintf("Swap %c and %c",...
                s(i), s(i+1)); %Store the action

    		open{end+1} = ns; 	% Add new state to Open List
        end
    end
end 