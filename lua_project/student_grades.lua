-- 定义一个存储学生成绩的Lua表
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

-- 为每个学生计算平均分并存储
local student_averages = {}
for student, scores in pairs(student_scores) do
    student_averages[student] = calculate_average(scores)
end

-- 打印每个学生的平均分
print("学生平均分:")
for student, average in pairs(student_averages) do
    print(student .. ": " .. string.format("%.2f", average))
end

-- 计算全班各科的平均分
local subject_totals = { math = 0, english = 0, science = 0 }
local student_count = 0

for _, scores in pairs(student_scores) do
    student_count = student_count + 1
    for subject, score in pairs(scores) do
        subject_totals[subject] = subject_totals[subject] + score
    end
end

print("\n科目平均分:")
for subject, total in pairs(subject_totals) do
    local subject_average = total / student_count
    print(subject .. ": " .. string.format("%.2f", subject_average))
end