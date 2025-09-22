# Function to solve quadratic equations of the form ax^2 + bx + c = 0
# Returns a tuple of solutions (real or complex)

function solve_quadratic(a, b, c)
    # Check if it's actually a quadratic equation
    if a == 0
        if b == 0
            if c == 0
                return "Infinite solutions (0 = 0)"
            else
                return "No solution (contradiction)"
            end
        else
            # Linear equation: bx + c = 0
            return (-c/b,)
        end
    end
    
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two distinct real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One repeated real root
        root = -b / (2*a)
        return (root,)
    else
        # Two complex conjugate roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return (root1, root2)
    end
end

# Example usage:
# solve_quadratic(1, -3, 2)  # Should return (2.0, 1.0)
# solve_quadratic(1, 0, 1)   # Should return (0.0+1.0im, 0.0-1.0im)
# solve_quadratic(0, 2, -4)  # Should return (2.0,)