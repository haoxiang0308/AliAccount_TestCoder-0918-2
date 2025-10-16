function result = linearEquationSolver(coeffMatrix, constants)
% LINEAREQUATIONSOLVER Solves linear equation systems in the form Ax = b
% 
% This function takes a coefficient matrix A and a constants vector b,
% and solves the linear system Ax = b for x.
%
% Syntax:
%   result = linearEquationSolver(coeffMatrix, constants)
%
% Inputs:
%   coeffMatrix - n x n coefficient matrix A
%   constants   - n x 1 constants vector b
%
% Output:
%   result - n x 1 solution vector x

% Validate inputs
[n, m] = size(coeffMatrix);
if n ~= m
    error('Coefficient matrix must be square');
end

if length(constants) ~= n
    error('Dimensions of coefficient matrix and constants vector do not match');
end

% Check if the matrix is singular or nearly singular
conditionNumber = cond(coeffMatrix);
if conditionNumber > 1e12
    warning('Matrix is ill-conditioned, results may be inaccurate');
end

% Solve the linear system using backslash operator (recommended in MATLAB)
result = coeffMatrix \ constants;

% Display results
fprintf('Linear system solved successfully.\n');
fprintf('Condition number: %.2e\n', conditionNumber);
fprintf('Solution vector:\n');
for i = 1:length(result)
    fprintf('  x_%d = %f\n', i, result(i));
end

end