#!/usr/bin/env lua

-- 定义一个包含学生成绩的表
local student_scores = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    David = 96,
    Eve = 88
}

-- 计算平均分的函数
local function calculate_average(scores)
    local sum = 0
    local count = 0
    for name, score in pairs(scores) do
        sum = sum + score
        count = count + 1
    end
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- 计算平均分
local average = calculate_average(student_scores)

-- 将结果打印到控制台
print("学生成绩:")
for name, score in pairs(student_scores) do
    print(name .. ": " .. score)
end
print("平均分: " .. string.format("%.2f", average))

-- 生成一个随机文件名
local random_name = "student_data_" .. math.random(10000, 99999) .. ".lua"

-- 将Lua表和平均分写入一个.lua文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据和平均分\n")
    file:write("local student_scores = {\n")
    for name, score in pairs(student_scores) do
        file:write(string.format("    %s = %d,\n", name, score))
    end
    file:write("}\n\n")
    file:write(string.format("local average_score = %.2f\n\n", average))
    file:write("-- 打印结果\n")
    file:write("for name, score in pairs(student_scores) do\n")
    file:write("    print(name .. \": \" .. score)\n")
    file:write("end\n")
    file:write("print(\"平均分: \" .. average_score)\n")
    file:close()
    print("数据已保存到文件: " .. random_name)
else
    print("错误: 无法创建文件 " .. random_name)
end
