MODULE IO_MOD
    USE PARAMETERS_MOD
    IMPLICIT NONE
CONTAINS

    SUBROUTINE LER_PARAMETROS()

        INTEGER :: IUNIT = 10, IERR  ! INITIALIZE UNIT NUMBER
        CHARACTER(LEN=100) :: NOME_VARIAVEL
        DOUBLE PRECISION :: VALOR_VARIAVEL

        ! OPEN INPUT CSV FILE
        OPEN(UNIT=IUNIT, FILE='parametros.csv', STATUS='OLD', ACTION='READ', IOSTAT=IERR)
        IF (IERR /= 0) STOP "error opening parametros.csv"
        ! OPEN OUTPUT FILES
        
        ! SKIP HEADER LINE
        READ(IUNIT, *, IOSTAT=IERR)

        ! READ PARAMETERS
        DO
            READ(IUNIT, *, IOSTAT=IERR) NOME_VARIAVEL, VALOR_VARIAVEL
            IF (IERR /= 0) EXIT
        
            SELECT CASE (TRIM(NOME_VARIAVEL))

                CASE ('ALPHA')
                    ALPHA = DBLE(VALOR_VARIAVEL)
                CASE ('BETA')
                    BETA = DBLE(VALOR_VARIAVEL)
                CASE ('GAMMA')
                    GAMMA = DBLE(VALOR_VARIAVEL)
                CASE ('MU')
                    MU = DBLE(VALOR_VARIAVEL)
                CASE ('OMEGA')
                    OMEGA = DBLE(VALOR_VARIAVEL)
                CASE ('T')
                    T = DBLE(VALOR_VARIAVEL)
                CASE ('N')
                    N = INT(VALOR_VARIAVEL)
                CASE('NN')
                    NN = INT(VALOR_VARIAVEL)
                CASE('NO_SECAO')
                    NO_SECAO = INT(VALOR_VARIAVEL)
                CASE('NO_DIV')
                    NO_DIV = INT(VALOR_VARIAVEL)
                CASE('NO_PER')
                    NO_PER = INT(VALOR_VARIAVEL)
                CASE('T_TRANS')
                    T_TRANS = INT(VALOR_VARIAVEL)
                
            END SELECT
        END DO

        CLOSE(IUNIT)
        !*** WRITE OUTPUT TO TESTE.CSV ***!

        OPEN(NEWUNIT=IUNIT, FILE='teste.csv', STATUS='REPLACE', IOSTAT=IERR)

        IF (IERR /= 0) THEN
            PRINT*, "Error creating output file!"
            STOP    
        END IF

        !*** WRITE VARIABLES IN THE EXACT ORDER OF THE INPUT FORMAT ***!
        WRITE(IUNIT,*) "ALPHA", ALPHA
        WRITE(IUNIT,*) "BETA", BETA
        WRITE(IUNIT,*) "GAMMA", GAMMA
        WRITE(IUNIT,*) "MU", MU
        WRITE(IUNIT,*) "OMEGA", OMEGA
        WRITE(IUNIT,*) "T", T
        WRITE(IUNIT,*) "N", N
        WRITE(IUNIT,*) "NN", NN
        WRITE(IUNIT,*) "NO_SECAO", NO_SECAO
         WRITE(IUNIT,*) "NO_DIV", NO_DIV
         WRITE(IUNIT,*) "NO_PER", NO_PER
         WRITE(IUNIT,*) "T_TRANS", T_TRANS

    !*** CLEANUP ***!
        CLOSE(IUNIT)

    END SUBROUTINE LER_PARAMETROS

!__________________________________________________________________________________________________________________________________________________


END MODULE IO_MOD