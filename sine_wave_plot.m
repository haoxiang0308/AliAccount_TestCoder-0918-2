% This script plots a sine wave
x = linspace(0, 2*pi, 1000); % Create 1000 points from 0 to 2*pi
y = sin(x); % Calculate the sine of each x value

% Plot the sine wave
figure;
plot(x, y, 'b-', 'LineWidth', 2);
xlabel('x');
ylabel('sin(x)');
title('Plot of Sine Wave');
grid on;