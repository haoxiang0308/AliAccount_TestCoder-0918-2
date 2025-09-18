-- 定义一个包含学生成绩的Lua表
local student_scores = {
    ["Alice"] = { math = 95, english = 87, science = 92 },
    ["Bob"] = { math = 78, english = 82, science = 85 },
    ["Charlie"] = { math = 90, english = 93, science = 88 },
    ["Diana"] = { math = 85, english = 89, science = 91 }
}

-- 计算单个学生的平均分
local function calculate_average(scores)
    local total = 0
    local count = 0
    for _, score in pairs(scores) do
        total = total + score
        count = count + 1
    end
    return total / count
end

-- 为每个学生计算并打印平均分
for student, scores in pairs(student_scores) do
    local avg = calculate_average(scores)
    print(student .. "'s average score: " .. string.format("%.2f", avg))
end