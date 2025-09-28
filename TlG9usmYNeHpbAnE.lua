-- Lua script to store student grades and calculate average

-- Define a table to store student data
local studentGrades = {
    { name = "Alice", grade = 85 },
    { name = "Bob", grade = 92 },
    { name = "Charlie", grade = 78 },
    { name = "Diana", grade = 96 },
    { name = "Eve", grade = 88 }
}

-- Function to calculate the average grade
local function calculateAverage(gradesTable)
    local sum = 0
    local count = 0
    for i, student in ipairs(gradesTable) do
        sum = sum + student.grade
        count = count + 1
    end
    if count == 0 then
        return 0
    end
    return sum / count
end

-- Calculate the average
local averageGrade = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end
print("\nAverage Grade: " .. averageGrade)

-- Return the table and average for potential external use
return {
    grades = studentGrades,
    average = averageGrade
}