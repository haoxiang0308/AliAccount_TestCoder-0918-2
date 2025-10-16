-- Lua table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate and print average
local avg_grade = calculate_average(student_grades)
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end
print("\nAverage Grade: " .. string.format("%.2f", avg_grade))

-- Return the table and average for potential external use
return {
    grades = student_grades,
    average = avg_grade
}