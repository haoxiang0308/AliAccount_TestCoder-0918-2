      SUBROUTINE DOTPRODUCT(VEC1, VEC2, N, RESULT)
C
C     计算两个向量的点积
C     参数:
C       VEC1   - 第一个向量 (输入)
C       VEC2   - 第二个向量 (输入)
C       N      - 向量长度 (输入)
C       RESULT - 点积结果 (输出)
C
      IMPLICIT NONE
      INTEGER N, I
      REAL VEC1(N), VEC2(N), RESULT

      RESULT = 0.0
      DO 10 I = 1, N
         RESULT = RESULT + VEC1(I) * VEC2(I)
   10 CONTINUE

      RETURN
      END
