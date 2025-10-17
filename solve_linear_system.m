function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < eps
            warning('矩阵接近奇异，可能无唯一解');
        end
    end
    
    % 求解线性方程组
    try
        solution = A \ b;  % 使用MATLAB的左除运算符求解
    catch ME
        error('求解过程中出现错误: %s', ME.message);
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    residual_norm = norm(residual);
    
    fprintf('解的残差范数: %.6f\n', residual_norm);
    
    if residual_norm > 1e-10
        warning('解的精度可能较低，残差范数较大');
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 三元线性方程组
    % 2x + y - z = 8
    % -3x - y + 2z = -11
    % -2x + y + 2z = -3
    A1 = [2, 1, -1; -3, -1, 2; -2, 1, 2];
    b1 = [8; -11; -3];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵 A = \n');
    disp(A1);
    fprintf('常数向量 b = \n');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量 x = \n');
    disp(x1);
    
    % 示例2: 二元线性方程组
    % 3x + 2y = 7
    % x - y = 1
    A2 = [3, 2; 1, -1];
    b2 = [7; 1];
    
    fprintf('\n示例2:\n');
    fprintf('系数矩阵 A = \n');
    disp(A2);
    fprintf('常数向量 b = \n');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解向量 x = \n');
    disp(x2);
end