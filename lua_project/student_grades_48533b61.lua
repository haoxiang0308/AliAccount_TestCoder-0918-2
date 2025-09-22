-- 定义一个包含学生成绩的Lua表
local student_grades = {
    ["Alice"] = { math = 95, science = 87, english = 92 },
    ["Bob"] = { math = 78, science = 85, english = 80 },
    ["Charlie"] = { math = 90, science = 93, english = 88 },
    ["David"] = { math = 82, science = 79, english = 85 },
    ["Eva"] = { math = 96, science = 91, english = 94 }
}

-- 计算单个学生的平均分
local function calculate_average(grades)
    local sum = 0
    local count = 0
    for _, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    return sum / count
end

-- 为每个学生计算并打印平均分
print("学生平均分:")
for student, grades in pairs(student_grades) do
    local avg = calculate_average(grades)
    print(student .. ": " .. string.format("%.2f", avg))
end