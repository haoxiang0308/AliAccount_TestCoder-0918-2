import random
import string

def factorial(n):
    """
    计算给定数字的阶乘
    
    参数:
    n (int): 非负整数
    
    返回:
    int: n的阶乘值
    
    异常:
    ValueError: 当输入为负数时抛出异常
    """
    if n < 0:
        raise ValueError("阶乘不能计算负数")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result

def save_factorial_function_to_random_file():
    """
    将阶乘函数保存到一个随机命名的文件中
    """
    # 生成随机文件名
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
    
    # 获取当前文件的内容
    with open(__file__, 'r', encoding='utf-8') as source_file:
        content = source_file.read()
    
    # 提取阶乘函数的定义部分
    factorial_func_code = '''def factorial(n):
    """
    计算给定数字的阶乘
    
    参数:
    n (int): 非负整数
    
    返回:
    int: n的阶乘值
    
    异常:
    ValueError: 当输入为负数时抛出异常
    """
    if n < 0:
        raise ValueError("阶乘不能计算负数")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result'''

    # 将阶乘函数保存到随机命名的文件中
    with open(random_filename, 'w', encoding='utf-8') as target_file:
        target_file.write(factorial_func_code)
    
    print(f"阶乘函数已保存到文件: {random_filename}")
    return random_filename

# 示例用法
if __name__ == "__main__":
    # 测试阶乘函数
    print("5的阶乘是:", factorial(5))
    print("0的阶乘是:", factorial(0))
    print("10的阶乘是:", factorial(10))
    
    # 将阶乘函数保存到随机命名的文件中
    save_factorial_function_to_random_file()