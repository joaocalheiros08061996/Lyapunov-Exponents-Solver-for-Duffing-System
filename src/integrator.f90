MODULE INTEGRATOR_MOD
    USE PARAMETERS_MOD
    USE ODE_MOD
    IMPLICIT NONE

CONTAINS

    SUBROUTINE INTEGRATOR()
        IMPLICIT NONE

        ! ARGUMENTS WHICH BELONG TO THE SUBROUTINE
        INTEGER :: I
        DOUBLE PRECISION :: H, ONE, PI
        DOUBLE PRECISION,DIMENSION(1:6) :: K1, K2, K3, K4, XAUX
        !______________________________________________________________________________
        ! INITIALIZE THE DUMMY VARIABLES

        ONE = 1.0D0
        PI = 4*DATAN(ONE)
        H=(2*PI)/(OMEGA*DBLE((NO_DIV)))

        DO I = 1, NN
            K1(I) = 0.0D0
            K2(I) = 0.0D0
            K3(I) = 0.0D0
            K4(I) = 0.0D0
            XAUX(I) = 0.0D0
        END DO
        !_____________________________________________________________________________________
        ! RUNGE-KUTTA METHOD

        CALL DUFFING(K1, T, X, ALPHA, BETA, GAMMA, MU, OMEGA)
        DO I = 1, NN
            XAUX(I) = X(I) + (0.5*H*K1(I))
        END DO

        CALL DUFFING(K2, T, XAUX, ALPHA, BETA, GAMMA, MU, OMEGA)
        DO I = 1, NN
            XAUX(I) = X(I) + (0.5*H*K2(I))
        END DO

        CALL DUFFING(K3, T, XAUX, ALPHA, BETA, GAMMA, MU, OMEGA)
        DO I = 1, NN
            XAUX(I) = X(I) + (H*K3(I))
        END DO

        CALL DUFFING(K4, T, XAUX, ALPHA, BETA, GAMMA, MU, OMEGA)
        DO I = 1, NN
            X(I) = X(I) + (H/6)*(K1(I) + (2*K2(I)) + (2*K3(I)) + K4(I))
        END DO

        WRITE(1,*) T, X

        T = T + H

        END SUBROUTINE INTEGRATOR

END MODULE INTEGRATOR_MOD