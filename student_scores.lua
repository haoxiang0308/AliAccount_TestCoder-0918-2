-- Lua script to store student scores and calculate average

-- Table to store student data
local student_scores = {
    { name = "Alice", score = 95 },
    { name = "Bob", score = 87 },
    { name = "Charlie", score = 92 },
    { name = "Diana", score = 88 },
    { name = "Eve", score = 90 }
}

-- Function to calculate the average score
local function calculate_average(scores)
    local total = 0
    for i, student in ipairs(scores) do
        total = total + student.score
    end
    return total / #scores
end

-- Calculate and print the average
local average_score = calculate_average(student_scores)
print("Student Scores:")
for i, student in ipairs(student_scores) do
    print("  " .. student.name .. ": " .. student.score)
end
print("Average Score: " .. average_score)

-- Return the table and the average for potential external use
return {
    scores = student_scores,
    average = average_score
}