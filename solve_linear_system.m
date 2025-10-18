function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，尝试使用最小二乘解');
        solution = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，使用伪逆求解');
            solution = pinv(A) * b;
        else
            % 使用高斯消元法求解
            solution = A \ b;
        end
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    fprintf('解的残差: %.2e\n', residual);
end

% 示例用法
if false  % 将此设为false以避免在函数文件中执行示例
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x - y + 2z = 4
    % 3x + y - z = 2
    A = [2, 3, 1; 1, -1, 2; 3, 1, -1];
    b = [1; 4; 2];
    sol = solve_linear_system(A, b);
    fprintf('解: x=%.4f, y=%.4f, z=%.4f\n', sol(1), sol(2), sol(3));
end