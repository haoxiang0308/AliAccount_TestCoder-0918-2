-- Lua script to store student grades and calculate the average

-- Define a table to store student names and their scores
local student_grades = {
    Alice = 85,
    Bob = 78,
    Charlie = 92,
    Diana = 88,
    Edward = 76
}

-- Calculate the average score
local total_score = 0
local student_count = 0

for name, score in pairs(student_grades) do
    total_score = total_score + score
    student_count = student_count + 1
end

local average_score = total_score / student_count

-- Print the results
print("Student Grades:")
for name, score in pairs(student_grades) do
    print("  " .. name .. ": " .. score)
end

print("\nAverage Score: " .. average_score)

-- Return the table and average for potential further use
return {
    grades = student_grades,
    average = average_score
}