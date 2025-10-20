function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
%
% Output:
%   solution - solution vector x that satisfies Ax = b

    % Check if the inputs are valid
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    if length(b) ~= n
        error('Vector b must have the same number of elements as the number of rows in A');
    end
    
    % Check if the matrix is singular
    if rcond(A) < eps
        warning('Matrix is singular or nearly singular');
        solution = A \ b;  % Use backslash operator which handles singular matrices
    else
        % Solve the system using the backslash operator (more efficient than inv(A)*b)
        solution = A \ b;
    end
end