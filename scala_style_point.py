import random
import string

# 模拟Scala样例类的特性
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

    def __eq__(self, other):
        """模拟样例类的相等性比较"""
        if isinstance(other, Point):
            return self.x == other.x and self.y == other.y
        return False

    def copy(self, x=None, y=None):
        """模拟样例类的copy功能"""
        new_x = x if x is not None else self.x
        new_y = y if y is not None else self.y
        return Point(new_x, new_y)

# 创建坐标点实例
original_point = Point(3.5, 4.2)
print(f"原始坐标点: {original_point}")

# 展示类似样例类的复制功能
copied_point = original_point.copy(y=5.0)
print(f"复制并修改y值后的坐标点: {copied_point}")

# 展示相等性比较
point1 = Point(1.0, 2.0)
point2 = Point(1.0, 2.0)
point3 = Point(2.0, 3.0)

print(f"point1: {point1}")
print(f"point2: {point2}")
print(f"point3: {point3}")
print(f"point1 == point2: {point1 == point2}")
print(f"point1 == point3: {point1 == point3}")

# 生成随机文件名并保存坐标点信息
random_filename = "Point_" + ''.join(random.choices(string.ascii_letters + string.digits, k=12)) + ".txt"

with open(random_filename, 'w') as file:
    file.write(f"Original Point: {original_point}\n")
    file.write(f"Copied Point: {copied_point}\n")
    file.write(f"Comparison results:\n")
    file.write(f"point1 == point2: {point1 == point2}\n")
    file.write(f"point1 == point3: {point1 == point3}\n")

print(f"\n坐标点信息已保存到随机命名的文件: {random_filename}")

# 验证文件内容
print("\n验证文件内容:")
with open(random_filename, 'r') as file:
    print(file.read())