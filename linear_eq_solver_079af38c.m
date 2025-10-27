function [x, flag] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   flag - 求解状态 (1=成功, 0=奇异矩阵, -1=维数不匹配)

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数与向量b的长度不匹配');
    end
    
    % 检查矩阵是否为奇异矩阵
    if rcond(A) < eps
        warning('矩阵接近奇异，解可能不准确');
        x = A \ b;  % 使用MATLAB的左除运算符求解
        flag = 0;   % 标记为奇异矩阵
    else
        x = A \ b;  % 使用MATLAB的左除运算符求解
        flag = 1;   % 标记为成功
    end
    
    % 验证解的正确性
    residual = norm(A*x - b);
    if residual > 1e-10
        fprintf('警告: 解的残差较大，值为 %.2e\n', residual);
    end
end

% 示例用法
function demo()
    % 示例1: 一般线性方程组
    A1 = [2, 1, 1;
          1, 3, 2;
          1, 0, 0];
    b1 = [4; 5; 1];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵 A:\n');
    disp(A1);
    fprintf('常数向量 b:\n');
    disp(b1);
    
    [x1, flag1] = solve_linear_system(A1, b1);
    
    fprintf('解向量 x:\n');
    disp(x1);
    fprintf('求解状态: %s\n\n', getStatusString(flag1));
    
    % 示例2: 奇异矩阵
    A2 = [1, 2;
          2, 4];  % 行列式为0的奇异矩阵
    b2 = [3; 6];
    
    fprintf('示例2 (奇异矩阵):\n');
    [x2, flag2] = solve_linear_system(A2, b2);
    
    fprintf('解向量 x:\n');
    disp(x2);
    fprintf('求解状态: %s\n\n', getStatusString(flag2));
end

% 辅助函数：获取状态字符串
function str = getStatusString(flag)
    switch flag
        case 1
            str = '成功';
        case 0
            str = '奇异矩阵';
        otherwise
            str = '未知';
    end
end

% 运行示例
demo();