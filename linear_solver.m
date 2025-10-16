function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM Solves a linear system of equations Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
% Output:
%   x - solution vector (n x 1)

% Check if the inputs are valid
if size(A, 1) ~= size(A, 2)
    error('Matrix A must be square');
end

if size(A, 1) ~= length(b)
    error('Dimensions of A and b do not match');
end

% Check if matrix A is singular
if rcond(A) < eps
    warning('Matrix is close to singular, solution may be inaccurate');
end

% Solve the linear system Ax = b
x = A \ b;

% Optional: Display the solution
fprintf('Solution vector x:\n');
for i = 1:length(x)
    fprintf('x(%d) = %.6f\n', i, x(i));
end

end