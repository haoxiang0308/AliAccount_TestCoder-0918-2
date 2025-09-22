function avg = calculate_average(data)
% calculate_average Computes the average of a vector
%   avg = calculate_average(data) returns the average value of the elements in vector data.

if isempty(data)
    avg = 0;
else
    avg = sum(data) / length(data);
end