-- Lua script to create student grades table, calculate average, and save to random named file

-- Table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
local average = calculateAverage(studentGrades)

-- Function to generate a random filename
local function generateRandomFilename()
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "grades_"
    
    for i = 1, 8 do  -- 8 random characters
        local randomIndex = math.random(1, #chars)
        filename = filename .. chars:sub(randomIndex, randomIndex)
    end
    
    filename = filename .. ".lua"
    return filename
end

-- Generate random filename
math.randomseed(os.time()) -- Seed the random number generator
local randomFilename = generateRandomFilename()

-- Create the content to be saved
local fileContent = "-- Student grades data saved to random file\n\n"
fileContent = fileContent .. "local studentGrades = {\n"
for i, student in ipairs(studentGrades) do
    fileContent = fileContent .. "    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n"
end
fileContent = fileContent .. "}\n\n"
fileContent = fileContent .. "-- Average grade\n"
fileContent = fileContent .. "local average = " .. string.format("%.2f", average) .. "\n\n"
fileContent = fileContent .. "return {\n    grades = studentGrades,\n    average = average\n}\n"

-- Write to the random named file
local file = io.open(randomFilename, "w")
if file then
    file:write(fileContent)
    file:close()
    print("Student grades and average saved to: " .. randomFilename)
    print("\nGrades:")
    for i, student in ipairs(studentGrades) do
        print(student.name .. ": " .. student.grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", average))
else
    print("Error: Could not create file " .. randomFilename)
end