function avg = calculateAverage_fRCLfvBlMV(values)
% calculateAverage_fRCLfvBlMV Computes the average of input values
%   avg = calculateAverage_fRCLfvBlMV(values) returns the average of the 
%   elements in the vector 'values'.
%
%   Input:
%       values - a numeric vector
%
%   Output:
%       avg - the average value of the elements in 'values'

    % Check if input is empty
    if isempty(values)
        error('Input vector is empty');
    end
    
    % Calculate the average
    avg = sum(values) / length(values);
    
end