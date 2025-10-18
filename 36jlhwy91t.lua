-- 学生成绩数据
local studentData = {

    students = {
        {"name" = "Alice", "score" = 85},
        {"name" = "Bob", "score" = 92},
        {"name" = "Charlie", "score" = 78},
        {"name" = "Diana", "score" = 96},
        {"name" = "Eve", "score" = 88},
    },
    
    average = 87.80
}

-- 打印成绩信息
print("学生成绩:")
for i, student in ipairs(studentData.students) do
    print(student.name .. ": " .. student.score)
end

print("\n平均分: " .. studentData.average)

return studentData
