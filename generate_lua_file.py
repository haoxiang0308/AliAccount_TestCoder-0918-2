import random

# 定义一个包含学生成绩的字典（模拟Lua表）
student_scores = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "David": 96,
    "Eve": 88
}

# 计算平均分
average = sum(student_scores.values()) / len(student_scores)

# 生成一个随机文件名
random_name = f"student_data_{random.randint(10000, 99999)}.lua"

# 将Lua表和平均分写入一个.lua文件
with open(random_name, "w", encoding="utf-8") as file:
    file.write("-- 学生成绩数据和平均分\n")
    file.write("local student_scores = {\n")
    for name, score in student_scores.items():
        file.write(f"    {name} = {score},\n")
    file.write("}\n\n")
    file.write(f"local average_score = {average:.2f}\n\n")
    file.write("-- 打印结果\n")
    file.write("for name, score in pairs(student_scores) do\n")
    file.write("    print(name .. \": \" .. score)\n")
    file.write("end\n")
    file.write('print("平均分: " .. average_score)\n')

print(f"数据已保存到文件: {random_name}")
