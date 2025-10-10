C This file contains a Fortran subprogram to calculate the dot product of two vectors.
      SUBROUTINE DOT_PRODUCT(N, A, B, RESULT)
C
C     This subroutine calculates the dot product of two vectors A and B.
C
C     Parameters:
C     N      - Integer, the number of elements in the vectors.
C     A      - Real array of size N, the first vector.
C     B      - Real array of size N, the second vector.
C     RESULT - Real, the calculated dot product, returned by the subroutine.
C
      INTEGER N
      REAL A(N), B(N), RESULT
C
      INTEGER I
C
      RESULT = 0.0
      DO 10 I = 1, N
          RESULT = RESULT + A(I) * B(I)
10    CONTINUE
C
      RETURN
      END