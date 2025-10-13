C This Fortran subroutine calculates the dot product of two vectors.
C It takes the size of the vectors (N) and the two vectors (A and B) as input,
C and returns the result in the variable DOT_PRODUCT_RESULT.
      SUBROUTINE CALCULATE_DOT_PRODUCT(A, B, N, DOT_PRODUCT_RESULT)
      INTEGER N, I
      REAL A(N), B(N), DOT_PRODUCT_RESULT
      DOT_PRODUCT_RESULT = 0.0
      DO I = 1, N
         DOT_PRODUCT_RESULT = DOT_PRODUCT_RESULT + A(I) * B(I)
      ENDDO
      RETURN
      END