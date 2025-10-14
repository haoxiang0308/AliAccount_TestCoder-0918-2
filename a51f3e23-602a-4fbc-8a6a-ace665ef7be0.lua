-- Define a Lua table to store student scores
local student_scores = {
    Alice = 92,
    Bob = 88,
    Charlie = 75,
    Diana = 96,
    Edward = 84
}

-- Calculate the average score
local total = 0
local count = 0
for name, score in pairs(student_scores) do
    total = total + score
    count = count + 1
end

local average = total / count

-- Print the results
print("Student Scores:")
for name, score in pairs(student_scores) do
    print(name .. ": " .. score)
end
print("Average Score: " .. average)

-- Return the table and average for potential further use if loaded as a module
return { scores = student_scores, average = average }
