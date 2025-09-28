-- 学生成绩数据和平均分
local student_scores = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    David = 96,
    Eve = 88,
}

local average_score = 87.80

-- 打印结果
for name, score in pairs(student_scores) do
    print(name .. ": " .. score)
end
print("平均分: " .. average_score)
