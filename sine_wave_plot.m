% This MATLAB script plots a sine wave

% Define the x-axis values
x = linspace(0, 4*pi, 1000); % 1000 points from 0 to 4*pi

% Calculate the y-axis values (sine of x)
y = sin(x);

% Create the plot
figure; % Create a new figure window
plot(x, y); % Plot y vs x

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Sine Wave');

% Add a grid for better readability
grid on;

% Optional: Save the figure as an image file
% saveas(gcf, 'sine_wave.png'); % Uncomment this line to save the plot as a PNG file