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
        return (x,)
    else
        # Complex roots
        sqrt_discriminant = sqrt(-discriminant)
        real_part = -b / (2*a)
        imag_part = sqrt_discriminant / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Example usage:
# a, b, c = 1.0, -3.0, 2.0
# roots = solve_quadratic(a, b, c)
# println("Roots: ", roots)