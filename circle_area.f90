! This Fortran program calculates the area of a circle.
program calculate_circle_area
    implicit none
    real, parameter :: pi = 3.141592653589793
    real :: radius
    real :: area

    write(*,*) 'This program calculates the area of a circle.'
    write(*,*) 'Please enter the radius:'
    read(*,*) radius

    area = pi * radius**2

    write(*,*) 'The area of the circle with radius ', radius, ' is ', area
end program calculate_circle_area