import random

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
num_students = len(grades)
average_score = total_score / num_students

# 生成随机文件名
random_num = random.randint(10000, 99999)
filename = f"grades_{random_num}.lua"

# 生成Lua文件内容
lua_content = f"""local studentGrades = {{
{', '.join([f'    {name} = {score}' for name, score in grades.items()])}
}}
local averageScore = {average_score:.2f}
print("Average Score: " .. averageScore)
"""

# 写入文件
with open(filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"Data saved to {filename}")