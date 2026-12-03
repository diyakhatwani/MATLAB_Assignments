clc;
clear;

%Input and target data
X = [1 2 3 4 5];	% 1 * 5
T = [2 4 6 8 10];	%1 * 5

% Create Feedforward Neural Network
net = feedforwardnet(5);

%Disable training window
net.trainparam.showWindow = false;

%Disable Training window
net = configure(net , X, T);

%Output BEFORE Training 
Y_before = net(X);

%Train the network
net = train(net,X,T);

%output AFTER Training
Y_after = net(X);

%Display results 
disp("Feedforward Neural network Output")

disp("Tnput Target Before_Training    After_Training")

for i = 1:length(X)
    fprintf("%d 	%d	%.2f    	%.2f\n",...
        X(i), T(i), Y_before(i), Y_after(i));
end

