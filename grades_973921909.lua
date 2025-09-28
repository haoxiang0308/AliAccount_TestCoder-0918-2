-- Lua script to store student grades and calculate average

-- Table to store student data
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
    for i, student in ipairs(gradesTable) do
        sum = sum + student.grade
    end
    return sum / #gradesTable
end

-- Calculate the average
local average = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end
print("\nAverage Grade: " .. average)

-- Return the data and average for potential further use
return {
    grades = studentGrades,
    average = average
}