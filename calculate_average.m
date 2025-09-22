function avg = calculate_average(input_array)
% calculate_average computes the average value of an input array
% Usage: avg = calculate_average(array)
% Input: array - numeric array
% Output: avg - average value of the array elements

if isempty(input_array)
    error('Input array is empty');
end

avg = sum(input_array(:)) / numel(input_array);
end