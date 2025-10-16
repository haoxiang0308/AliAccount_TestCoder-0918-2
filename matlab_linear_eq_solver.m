function solution = matlab_linear_eq_solver(A, b)
% MATLAB_LINEAR_EQ_SOLVER - Solves linear equation systems Ax = b
%
% This function solves a system of linear equations using MATLAB's
% built-in linear solver. It includes error checking and validation
% of inputs to ensure the system can be solved properly.
%
% Inputs:
%   A - Coefficient matrix (n x n)
%   b - Right-hand side vector (n x 1)
%
% Output:
%   solution - Solution vector (n x 1) such that A*solution = b

% Input validation
if nargin ~= 2
    error('Two inputs required: coefficient matrix A and constants vector b');
end

% Check if A is a square matrix
[rows_A, cols_A] = size(A);
if rows_A ~= cols_A
    error('Coefficient matrix A must be square');
end

% Check dimensions compatibility
if length(b) ~= rows_A
    error('Dimensions of A and b are incompatible');
end

% Check if the matrix is singular or nearly singular
det_A = det(A);
if abs(det_A) < eps
    warning('Matrix A is singular or nearly singular. Solution may not exist or may not be unique.');
end

% Solve the linear system using MATLAB's backslash operator
% This automatically chooses the best algorithm based on the matrix properties
solution = A \ b;

% Verify the solution by computing residual
residual = A * solution - b;
residual_norm = norm(residual);

% Display information about the solution
fprintf('Linear system solved.\n');
fprintf('Residual norm: %.2e\n', residual_norm);
fprintf('Solution vector:\n');
for i = 1:length(solution)
    fprintf('  x[%d] = %10.6f\n', i, solution(i));
end

% Return the solution
end