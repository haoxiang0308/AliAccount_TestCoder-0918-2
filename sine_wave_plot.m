% This script generates and plots a sine wave.
% It creates a vector of x-values, computes the corresponding y-values (sine of x),
% and then plots the result.

% Define the range of x values from 0 to 4*pi
x = 0:0.01:4*pi;

% Calculate the corresponding y values (sine wave)
y = sin(x);

% Plot the sine wave
plot(x, y);

% Add labels and a title for clarity
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');

% Optional: Add a grid for better readability
grid on;
