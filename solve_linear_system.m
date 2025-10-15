function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves the linear system Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   solution - solution vector (n x 1) such that Ax = b

% Check if inputs are valid
if size(A, 1) ~= size(A, 2)
    error('Matrix A must be square');
end

if size(A, 1) ~= length(b)
    error('Dimensions of A and b must be compatible');
end

% Solve the linear system Ax = b
% Using the backslash operator which is more numerically stable than inv(A)*b
solution = A \ b;

% Check if the solution is valid (not containing NaN or Inf)
if any(isnan(solution)) || any(isinf(solution))
    warning('Solution may be inaccurate due to singular or ill-conditioned matrix');
end

end