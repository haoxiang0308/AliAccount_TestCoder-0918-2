import random
import string

# 模拟Scala样例类的功能
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __repr__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_string(self):
        return f"Point({self.x}, {self.y})"

# 创建一个坐标点实例
point = Point(3.5, 4.2)
print(f"创建的坐标点: {point}")

# 生成随机文件名
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(8))
    return f"point_{random_string}.txt"

random_filename = generate_random_filename()

# 将坐标点信息写入文件
with open(random_filename, 'w') as file:
    file.write(point.to_string())

print(f"坐标点已保存到文件: {random_filename}")