import random
import string
import os

def generate_random_filename(extension):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.{extension}"

def copy_matlab_function_with_random_name():
    """Copy the MATLAB function with a random filename."""
    # Original MATLAB function content
    matlab_function_content = """function result = calculate_mean(data)
% This function calculates the mean of the input data
% Input: data - array or matrix of numbers
% Output: result - the mean value

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end"""

    # Generate a random filename with .m extension for MATLAB
    random_filename = generate_random_filename("m")
    
    # Write the function to the new file with random name
    with open(f"/workspace/{random_filename}", 'w') as f:
        f.write(matlab_function_content)
    
    print(f"MATLAB function saved as: {random_filename}")
    return random_filename

# Run the function to create a MATLAB file with random name
random_matlab_file = copy_matlab_function_with_random_name()