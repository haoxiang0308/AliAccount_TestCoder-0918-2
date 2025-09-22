function avg = computeAverage(inputArray)
% computeAverage calculates the average (mean) of the elements in an array.
%
% Input:
%   inputArray - A numeric array
%
% Output:
%   avg - The average value of the elements in inputArray

    if isempty(inputArray)
        error('Input array is empty');
    end
    
    avg = sum(inputArray(:)) / numel(inputArray);
end