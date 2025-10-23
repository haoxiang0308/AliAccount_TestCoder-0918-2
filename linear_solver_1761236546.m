function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能有无穷多解或无解');
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_num = cond(A);
    if cond_num > 1e12
        warning('系数矩阵接近奇异，解可能不稳定');
    end
    
    % 使用左除运算求解线性方程组
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning(['解的残差较大: ', num2str(residual)]);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量 x = \n');
    disp(x');
    fprintf('残差 norm(A*x-b) = %e\n', residual);
end