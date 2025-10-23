% 示例：使用solve_linear_system函数求解线性方程组

% 示例1: 三元线性方程组
% 2x + 3y + z = 1
% x + 4y + 2z = 2
% 3x + y + 5z = 3
A1 = [2, 3, 1;
      1, 4, 2;
      3, 1, 5];
b1 = [1; 2; 3];

fprintf('示例1: 解线性方程组\n');
x1 = solve_linear_system(A1, b1);

% 示例2: 二元线性方程组
% 3x + 2y = 7
% x + 4y = 6
A2 = [3, 2;
      1, 4];
b2 = [7; 6];

fprintf('\n示例2: 解线性方程组\n');
x2 = solve_linear_system(A2, b2);

% 验证解的正确性
fprintf('\n验证示例2的解:\n');
fprintf('A2 * x2 = \n');
disp(A2 * x2);
fprintf('b2 = \n');
disp(b2);