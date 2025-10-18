import random
import string
import os

def generate_random_filename(ext=".lua"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + ext

def create_student_grades_lua_file():
    # 学生成绩数据
    students = [
        {"name": "Alice", "score": 85},
        {"name": "Bob", "score": 92},
        {"name": "Charlie", "score": 78},
        {"name": "Diana", "score": 96},
        {"name": "Eve", "score": 88}
    ]
    
    # 计算平均分
    total = sum(student["score"] for student in students)
    average = total / len(students)
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 创建Lua文件内容
    lua_content = f"""-- 学生成绩数据
local studentData = {{

    students = {{\n"""
    
    for student in students:
        lua_content += f'        {{name = "{student["name"]}", score = {student["score"]}}},\n'
    
    lua_content += f"""    }},
    
    average = {average:.2f}
}}

-- 打印成绩信息
print("学生成绩:")
for i, student in ipairs(studentData.students) do
    print(student.name .. ": " .. student.score)
end

print("\\n平均分: " .. studentData.average)

return studentData
"""
    
    # 写入文件
    filepath = os.path.join("/workspace", filename)
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(lua_content)
    
    print(f"已创建文件: {filepath}")
    print(f"学生成绩: {students}")
    print(f"平均分: {average:.2f}")
    
    return filepath

# 执行函数
created_file = create_student_grades_lua_file()