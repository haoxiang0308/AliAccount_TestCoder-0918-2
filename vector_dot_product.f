C This file contains a Fortran subroutine to calculate the dot product of two vectors.
      PROGRAM TEST_DOT_PRODUCT
          INTEGER N
          PARAMETER (N=3)
          REAL A(N), B(N), RESULT
          
          A(1) = 1.0
          A(2) = 2.0
          A(3) = 3.0
          
          B(1) = 4.0
          B(2) = 5.0
          B(3) = 6.0
          
          CALL DOT_PRODUCT(A, B, N, RESULT)
          
          PRINT *, 'The dot product is: ', RESULT
      END
      
      SUBROUTINE DOT_PRODUCT(VEC1, VEC2, SIZE, RESULT)
          INTEGER SIZE, I
          REAL VEC1(SIZE), VEC2(SIZE), RESULT
          
          RESULT = 0.0
          DO I = 1, SIZE
              RESULT = RESULT + VEC1(I) * VEC2(I)
          ENDDO
      END