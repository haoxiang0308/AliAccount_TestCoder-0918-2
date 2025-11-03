function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2 1; 1 -3];
%   b = [5; 1];
%   x = solve_linear_system(A, b);

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('矩阵A不是方阵，将使用最小二乘法求解');
        x = A \ b;  % 使用最小二乘法求解
        return;
    end
    
    % 计算矩阵的行列式，检查是否为奇异矩阵
    detA = det(A);
    if abs(detA) < eps
        warning('矩阵A接近奇异，解可能不准确');
        x = A \ b;  % 仍然尝试求解
    else
        % 使用矩阵左除求解线性方程组
        x = A \ b;
    end
end