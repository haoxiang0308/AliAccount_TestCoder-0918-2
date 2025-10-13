-- Lua script to store student grades and calculate average

-- Define a table to store student data
local student_grades = {
    { name = "Alice", grade = 95 },
    { name = "Bob", grade = 87 },
    { name = "Charlie", grade = 92 },
    { name = "Diana", grade = 88 },
    { name = "Eve", grade = 90 }
}

-- Function to calculate the average grade
local function calculate_average(grades_table)
    local sum = 0
    local count = 0
    for i, student in ipairs(grades_table) do
        sum = sum + student.grade
        count = count + 1
    end
    if count == 0 then
        return 0
    end
    return sum / count
end

-- Calculate the average
local average = calculate_average(student_grades)

-- Print the table and the average
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end
print("\nAverage Grade: " .. average)

-- Return the table and average as a module
return {
    grades = student_grades,
    average = average
}