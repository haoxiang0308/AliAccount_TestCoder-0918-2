# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real root
        x = -b / (2*a)
        return (x, x)
    else
        # Complex roots
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Example usage:
# println(solve_quadratic(1.0, -5.0, 6.0))  # Should give (3.0, 2.0)
# println(solve_quadratic(1.0, 0.0, 1.0))   # Should give complex roots
# println(solve_quadratic(1.0, -2.0, 1.0))  # Should give (1.0, 1.0)