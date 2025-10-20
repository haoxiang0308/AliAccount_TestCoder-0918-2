function solution = linear_eq_solver_c88df91b(A, b)
% LINEAR_EQ_SOLVER_C88DF91B 求解线性方程组 Ax = b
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
    
    % 检查矩阵的秩以确定解的存在性
    rankA = rank(A);
    augmented_matrix = [A, b];
    rankAug = rank(augmented_matrix);
    
    if rankA ~= rankAug
        error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
    elseif rankA < n
        warning('方程组有无穷多解，返回一个特解');
    end
    
    % 使用MATLAB内置函数求解线性方程组
    % 使用左除运算符(\)是求解线性方程组最有效的方法
    solution = A \ b;
    
    % 验证解的正确性
    residual = A * solution - b;
    if norm(residual) > 1e-10
        warning('解的精度可能不高，残差为: %e', norm(residual));
    end
end

% 示例用法
function example_usage()
    % 示例1: 三元线性方程组
    % 2x + 3y - z = 1
    % x - y + 2z = 4
    % 3x + y + z = 7
    A = [2, 3, -1;
         1, -1, 2;
         3, 1, 1];
    b = [1; 4; 7];
    
    fprintf('示例1 - 求解线性方程组:\n');
    disp('系数矩阵 A:');
    disp(A);
    disp('常数向量 b:');
    disp(b);
    
    try
        x = linear_eq_solver_c88df91b(A, b);
        fprintf('解向量 x:\n');
        disp(x);
        
        % 验证解
        fprintf('验证 A*x - b:\n');
        disp(A*x - b);
    catch ME
        fprintf('求解过程中出现错误: %s\n', ME.message);
    end
    
    fprintf('\n');
    
    % 示例2: 奇异矩阵（无唯一解）
    fprintf('示例2 - 奇异矩阵:\n');
    A2 = [1, 2;
          2, 4];  % 行列式为0的矩阵
    b2 = [3; 6];
    
    try
        x2 = linear_eq_solver_c88df91b(A2, b2);
        fprintf('解向量 x2:\n');
        disp(x2);
    catch ME
        fprintf('求解过程中出现错误: %s\n', ME.message);
    end
end