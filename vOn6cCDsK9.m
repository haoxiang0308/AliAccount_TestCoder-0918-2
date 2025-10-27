function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('矩阵A不是方阵，使用最小二乘法求解');
        x = A \ b;  % 使用MATLAB的反斜杠运算符求解
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('矩阵A接近奇异，解可能不准确');
            x = A \ b;
        else
            % 使用高斯消元法求解
            x = A \ b;
        end
    end
end

% 示例用法
function example_usage()
    % 示例1: 普通线性方程组
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    
    fprintf('示例1:\n');
    disp('系数矩阵A1:');
    disp(A1);
    disp('常数向量b1:');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量x1:\n');
    disp(x1);
    
    % 验证解
    fprintf('验证 A1*x1 = b1:\n');
    disp(A1*x1);
    
    % 示例2: 另一个线性方程组
    A2 = [3, 2, -1;
          2, -2, 4;
          -1, 0.5, -1];
    b2 = [1; -2; 0];
    
    fprintf('\n示例2:\n');
    disp('系数矩阵A2:');
    disp(A2);
    disp('常数向量b2:');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解向量x2:\n');
    disp(x2);
    
    % 验证解
    fprintf('验证 A2*x2 = b2:\n');
    disp(A2*x2);
end