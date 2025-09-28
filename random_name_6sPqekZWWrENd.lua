-- Lua script to store student scores and calculate average

-- Define a table to store student names and their scores
local student_scores = {
    Alice = 92,
    Bob = 85,
    Charlie = 78,
    Diana = 96,
    Edward = 81
}

-- Calculate the average score
local total_score = 0
local num_students = 0
for name, score in pairs(student_scores) do
    total_score = total_score + score
    num_students = num_students + 1
end

local average_score = total_score / num_students

-- Print the results
print("Student Scores:")
for name, score in pairs(student_scores) do
    print(name .. ": " .. score)
end
print("Average Score: " .. average_score)

-- Return the table and average for potential external use
return {
    scores = student_scores,
    average = average_score
}