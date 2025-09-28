import random
import math

# 学生成绩数据
grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Edward": 88
}

# 计算平均分
total_score = sum(grades.values())
student_count = len(grades)
average_score = total_score / student_count

# 生成随机文件名
random_num = random.randint(10000, 99999)
filename = f"grades_{random_num}.lua"

# 生成Lua格式的字符串
grades_lua_str = "{\n"
for name, score in grades.items():
    grades_lua_str += f'  ["{name}"] = {score},\n'
grades_lua_str += "}"

# 写入文件
with open(filename, 'w') as f:
    f.write(f"local studentGrades = {grades_lua_str}\n")
    f.write(f"local averageScore = {average_score:.2f}\n")
    f.write('print("Average Score: " .. averageScore)\n')

print(f"Data written to {filename}")