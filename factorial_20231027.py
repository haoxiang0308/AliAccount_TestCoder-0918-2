def factorial(n):
    """
    计算一个非负整数 n 的阶乘。
    阶乘 n! 定义为 n * (n-1) * (n-2) * ... * 1。
    特别地，0! 定义为 1。
    """
    if n < 0:
        raise ValueError("阶乘不能计算负数")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# 示例用法
if __name__ == "__main__":
    print(f"5! = {factorial(5)}")
    print(f"0! = {factorial(0)}")