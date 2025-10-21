function result = solve_linear_equations(coeff_matrix, constants)
% SOLVE_LINEAR_EQUATIONS Solves linear equations of the form Ax = b
% 
% Inputs:
%   coeff_matrix - coefficient matrix A (n x n)
%   constants - constants vector b (n x 1)
%
% Output:
%   result - solution vector x that satisfies Ax = b

    % Validate inputs
    [rows, cols] = size(coeff_matrix);
    if rows ~= cols
        error('Coefficient matrix must be square');
    end
    
    if length(constants) ~= rows
        error('Dimensions of coefficient matrix and constants vector do not match');
    end
    
    % Check for singular matrix
    det_A = det(coeff_matrix);
    if abs(det_A) < eps
        warning('Matrix is singular or nearly singular');
    end
    
    % Solve using left division (Gaussian elimination)
    result = coeff_matrix \ constants;
end