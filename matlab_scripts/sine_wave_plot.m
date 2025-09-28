% This MATLAB script plots a sine wave.
% It generates a vector of x values from 0 to 2*pi,
% calculates the corresponding sine values,
% and plots them.

% Define the range of x values
x = linspace(0, 2*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y);

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Sine Wave');
grid on;

% Optional: Save the figure as an image
% Uncomment the next line if you want to save the plot
% saveas(gcf, 'sine_wave.png');