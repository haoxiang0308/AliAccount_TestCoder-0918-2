! Fortran subroutine to calculate the dot product of two vectors
!
! Input:
!   a, b: real arrays of size n
!   n: integer, size of the arrays
! Output:
!   result: real, the calculated dot product

subroutine calculate_dot_product(a, b, n, result)
    implicit none
    integer, intent(in) :: n
    real, intent(in) :: a(n), b(n)
    real, intent(out) :: result

    integer :: i

    result = 0.0
    do i = 1, n
        result = result + a(i) * b(i)
    end do
end subroutine calculate_dot_product

! Example program to demonstrate the subroutine
program test_dot_product
    implicit none
    integer, parameter :: n = 3
    real :: vector_a(n) = [1.0, 2.0, 3.0]
    real :: vector_b(n) = [4.0, 5.0, 6.0]
    real :: dot_product_result

    call calculate_dot_product(vector_a, vector_b, n, dot_product_result)

    print *, 'Vector A: ', vector_a
    print *, 'Vector B: ', vector_b
    print *, 'Dot Product: ', dot_product_result

end program test_dot_product