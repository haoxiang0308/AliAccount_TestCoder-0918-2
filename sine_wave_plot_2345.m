% MATLAB script to plot a sine wave
% Define the x-axis values
x = linspace(0, 2*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Plot of Sine Wave');

% Add a grid for better visualization
grid on;