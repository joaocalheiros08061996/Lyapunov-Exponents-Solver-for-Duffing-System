MODULE LYAPUNOV_MOD
    USE PARAMETERS_MOD
    IMPLICIT NONE
    
CONTAINS

    SUBROUTINE LYAPUNOV()
        IMPLICIT NONE

        !VARIABLES DECLARING

        !ARGUMENTS WHICH BELONG TO THE SUBROUTINE
        INTEGER :: I, J, K, L
        DOUBLE PRECISION :: TWO, H, ONE, PI
        DOUBLE PRECISION, DIMENSION(1:2) :: ZNORM
        DOUBLE PRECISION, DIMENSION(1:1) :: GSC

        ONE = 1.0D0
        TWO = 2.0D0
        PI = 4*DATAN(ONE)
        H=(2*PI)/(OMEGA*DBLE((NO_DIV)))

        DO I = 1, N 
            ZNORM(I) = 0.0D0
        END DO

        DO I = 1, (N-1)
            GSC(I) = 0.0D0
        END DO

        ! CONSTRUCTING A ORTHONORMAL BASIS BY GRAM-SCHMIT METHOD

        ! NORMALIZE THE FIRST VECTOR
        ZNORM(1) = 0.0D0

        DO J = 1, N
            ZNORM(1) = ZNORM(1) + (X(N*J + 1)*X(N*J + 1))
        END DO

        ZNORM(1) = DSQRT(ZNORM(1))

        DO J = 1, N
            X(N*J + 1) = X(N*J + 1)/ZNORM(1)
        END DO

        !_______________________________________________________________________
        !GENERATE THE ORTHONORMAL SET OF VECTORS

        DO J = 2, N

            !GENERATE J-1 GSR COEFFICIENTS
            DO K = 1, (J - 1)
                GSC(K) = 0.0D0
                DO L = 1, N
                    GSC(K) = GSC(K) + (X(N*L + J)*X(N*L + K))
                END DO
            END DO

            ! CONSTRUCTING A NEW VECTOR
            DO K = 1, N
                DO L = 1, (J - 1)
                    X(N*K + J) = X(N*K + J) - (GSC(L)*X(N*K + L))
                END DO
            END DO

        ! CALCULATE THE VECTOR'S NORM
        ZNORM(J) = 0.0

            DO K = 1, N
                ZNORM(J) = ZNORM(J) + (X(N*K + J)*X(N*K + J))
            END DO

        ZNORM(J) = DSQRT(ZNORM(J))

        !NORMALIZE THE NEW VECTOR

            DO K = 1, N
                X(N*K+J) = X(N*K+J)/ZNORM(J)
            END DO

        END DO

        !UPDATE RUNNING VECTORS MAGNITUDE
        DO K = 1, N
            CUM(K) = CUM(K) + (DLOG(ZNORM(K))/DLOG(TWO))
            EXPONENTS(K) = CUM(K)/(T + H)
        END DO

    END SUBROUTINE LYAPUNOV

END MODULE LYAPUNOV_MOD