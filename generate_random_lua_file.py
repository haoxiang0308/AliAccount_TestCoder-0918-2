import random
import string
import os

# Lua code for student grades
lua_code = '''-- Lua table to store student grades
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate and print average
local avg = calculateAverage(studentGrades)
print("Student Grades:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end
print("\\nAverage Grade: " .. string.format("%.2f", avg))

-- Return the table and average for use in other scripts
return {
    grades = studentGrades,
    average = avg
}
'''

# Generate a random filename
def generate_random_filename(length=8):
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + '.lua'

# Create the random-named Lua file
random_filename = generate_random_filename()
file_path = os.path.join('/workspace', random_filename)

with open(file_path, 'w') as f:
    f.write(lua_code)

print(f"Lua file created with random name: {random_filename}")