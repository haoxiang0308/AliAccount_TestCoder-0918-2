function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，使用最小二乘法求解');
        solution = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵的行列式是否为0（接近0）
        detA = det(A);
        if abs(detA) < 1e-10
            warning('系数矩阵接近奇异，解可能不稳定');
        end
        
        % 使用左除法求解线性方程组
        solution = A \ b;
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    if residual > 1e-8
        warning(['解的残差较大: ', num2str(residual)]);
    end
end