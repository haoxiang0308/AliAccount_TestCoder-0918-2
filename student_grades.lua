-- Lua script to store student grades and calculate average score
-- Store student grades in a table
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average score
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate the average score
local averageScore = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("Name: " .. student.name .. ", Grade: " .. student.grade)
end

print("\nAverage Score: " .. string.format("%.2f", averageScore))

-- Save the table and calculated average to a new file with random name
math.randomseed(os.time()) -- Seed the random number generator

-- Generate a random filename
local randomName = "student_data_" .. math.random(10000, 99999) .. ".lua"

-- Open file for writing
local file = io.open(randomName, "w")

if file then
    -- Write the student grades table
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    
    -- Write the average score
    file:write("-- Average score\n")
    file:write("local averageScore = " .. string.format("%.2f", averageScore) .. "\n\n")
    
    -- Write a function to get the data
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = averageScore\n")
    file:write("}\n")
    
    file:close()
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end