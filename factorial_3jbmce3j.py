def factorial(n):
    """
    计算给定数字n的阶乘
    :param n: 非负整数
    :return: n的阶乘值
    """
    if n < 0:
        raise ValueError("阶乘只能计算非负整数")
    elif n == 0 or n == 1:
        return 1
    else:
        result = 1
        for i in range(2, n + 1):
            result *= i
        return result

# 示例用法
if __name__ == "__main__":
    print(f"5的阶乘是: {factorial(5)}")
    print(f"0的阶乘是: {factorial(0)}")
    print(f"7的阶乘是: {factorial(7)}")
