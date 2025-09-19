-- 定义一个包含学生成绩的Lua表
local student_grades = {
    { name = "张三", math = 85, english = 92, science = 78 },
    { name = "李四", math = 90, english = 88, science = 85 },
    { name = "王五", math = 78, english = 85, science = 90 }
}

-- 计算每个学生的平均分
for i, student in ipairs(student_grades) do
    local total = student.math + student.english + student.science
    local average = total / 3
    student.average = average -- 将平均分添加到表中
end

-- 打印所有学生信息和平均分
print("学生信息和平均分:")
for i, student in ipairs(student_grades) do
    print(string.format("姓名: %s, 数学: %d, 英语: %d, 科学: %d, 平均分: %.2f",
          student.name, student.math, student.english, student.science, student.average))
end

return student_grades