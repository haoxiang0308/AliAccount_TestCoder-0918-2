function solution = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM Solves a linear system of equations Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
% Output:
%   solution - solution vector x (n x 1)

% Check if A is square
[rows, cols] = size(A);
if rows ~= cols
    error('Matrix A must be square');
end

% Check if dimensions match
if length(b) ~= rows
    error('Dimensions of A and b do not match');
end

% Solve the linear system
solution = A \ b;

% Verify the solution
residual = A * solution - b;
if norm(residual) > 1e-10
    warning('Solution may be inaccurate. Residual norm: %f', norm(residual));
end

end