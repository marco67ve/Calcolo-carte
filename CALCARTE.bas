' CALCARTE.BAS
' By Marco da Venezia, 1988
' Calcolo combinazioni e permutazioni di un mazzo di carte
' Versione QuickBASIC con ricorsione e nessun overflow

DEFDBL A-Z

DECLARE SUB CaricaValori ()
DECLARE SUB MescolaCarte (n)
DECLARE SUB StampaCombinazioni (n, k, maxStampe)
DECLARE SUB StampaPermutazioni (n, k, maxStampe)
DECLARE SUB RicorsivaPerm (posto, n, k, scelti(), usati(), maxStampe)

DECLARE FUNCTION Fattoriale (x)
DECLARE FUNCTION StimaCombinazioni (n, k)
DECLARE FUNCTION StimaPermutazioni (n, k)

DIM SHARED valori(52) AS INTEGER
DIM SHARED contaStampe AS LONG   ' Usiamo LONG per i contatori di stampa
DIM SHARED modalitaTest   ' 1 = test, 0 = stampa
DIM SHARED fileOut        ' file handle
                             
CLEAR , , 5000

CLS
PRINT "Programma combinazioni e permutazioni delle carte"
PRINT "================================================="
PRINT " 1 = test (cronometro, nessuna stampa)"
PRINT " 2 = stampa (salva su file risultati.txt)"
LOCATE , , 1: PRINT "Scegli modalit…: ";
scelta$ = INPUT$(1)
IF scelta$ = "1" OR scelta$ = "2" THEN
    IF scelta$ = "1" THEN
        modalitaTest = 1
    ELSE
        modalitaTest = 0
        fileOut = FREEFILE
        OPEN "combcart.ris" FOR OUTPUT AS fileOut
    END IF
    PRINT scelta$
ELSE
    PRINT
    END
END IF

INPUT "Quante carte ha il mazzo? (max 52) ", n
IF n < 1 OR n > 52 THEN
    PRINT "Numero non valido!"
    END
END IF

INPUT "Quante carte vuoi nella mano? ", k
IF k < 1 OR k > n THEN
    PRINT USING "La mano deve avere almeno 1 carta e al massimo ##"; n
    END
END IF

CaricaValori
MescolaCarte n

' --- COMBINAZIONI ---
maxRisultati = StimaCombinazioni(n, k)
PRINT : PRINT USING ">>> COMBINAZIONI (ordine CONTA): ################ risultati"; maxRisultati
IF maxRisultati > 1000 THEN
    maxRisultati = 1000
    IF modalitaTest = 0 THEN PRINT "Stampo solo i primi 1000 risultati"
END IF
t0 = TIMER
StampaCombinazioni n, k, maxRisultati
t1 = TIMER
PRINT USING "Tempo impiegato: ##.## secondi"; t1 - t0


' --- PERMUTAZIONI ---
maxRisultati = StimaPermutazioni(n, k)
PRINT : PRINT USING ">>> PERMUTAZIONI (ordine CONTA): ################ risultati"; maxRisultati
IF maxRisultati > 1000 THEN
    maxRisultati = 1000
    IF modalitaTest = 0 THEN PRINT "Stampo solo i primi 1000 risultati"
END IF
t0 = TIMER
StampaPermutazioni n, k, maxRisultati
t1 = TIMER
PRINT USING "Tempo impiegato: ##.## secondi"; t1 - t0

END

' ===========================================
' VALORI DELLE CARTE
DATA 101,102,103,104,105,106,107,108,109,110,111,112,113
DATA 201,202,203,204,205,206,207,208,209,210,211,212,213
DATA 301,302,303,304,305,306,307,308,309,310,311,312,313
DATA 401,402,403,404,405,406,407,408,409,410,411,412,413
' ===========================================

SUB CaricaValori
    FOR i = 1 TO 52
        READ valori(i)
    NEXT i
END SUB

FUNCTION Fattoriale (x)
    ris = 1
    FOR i = 2 TO x
        ris = ris * i
    NEXT i
    Fattoriale = ris
END FUNCTION

SUB MescolaCarte (n)
    '   MESCOLA (Fisher-Yates)
    RANDOMIZE TIMER
    FOR i = n TO 2 STEP -1
        j = INT(RND * i) + 1
        tmp = valori(i)
        valori(i) = valori(j)
        valori(j) = tmp
    NEXT i
END SUB

SUB RicorsivaPerm (posto, n, k, scelti(), usati(), maxStampe)
    ' --- controllo stack ---
    IF FRE(-2) < 1000 THEN
        PRINT "Stack quasi esaurito, fermo la ricorsione."
        END
    END IF
    IF contaStampe >= maxStampe THEN EXIT SUB

    IF posto > k THEN
        contaStampe = contaStampe + 1
        IF modalitaTest = 0 THEN
            FOR i = 1 TO k
                'PRINT valori(scelti(i)); " ";
                PRINT #fileOut, valori(scelti(i)); " ";
            NEXT i
            PRINT #fileOut,
        END IF
        
        EXIT SUB
    END IF

    FOR i = 1 TO n
        IF usati(i) = 0 THEN
            scelti(posto) = i
            usati(i) = 1
            RicorsivaPerm posto + 1, n, k, scelti(), usati(), maxStampe
            usati(i) = 0
        END IF
    NEXT i
END SUB

SUB StampaCombinazioni (n, k, maxStampe)
    '   COMBINAZIONI (iterative)
    DIM indici(k)

    FOR i = 1 TO k
        indici(i) = i
    NEXT i

    conta = 0

    DO
        conta = conta + 1
        IF conta > maxStampe THEN EXIT DO

        IF modalitaTest = 0 THEN
            FOR i = 1 TO k
                'PRINT valori(indici(i)); " ";
                PRINT #fileOut, valori(indici(i)); " ";
            NEXT i
            PRINT #fileOut,
        END IF

        i = k
        DO WHILE i > 0 AND indici(i) = n - k + i
            i = i - 1
        LOOP
        IF i = 0 THEN EXIT DO

        indici(i) = indici(i) + 1
        FOR j = i + 1 TO k
            indici(j) = indici(j - 1) + 1
        NEXT j
    LOOP
END SUB

SUB StampaPermutazioni (n, k, maxStampe)
    '   PERMUTAZIONI (ricorsive)
    DIM scelti(52)
    DIM usati(52)

    contaStampe = 0
    RicorsivaPerm 1, n, k, scelti(), usati(), maxStampe
END SUB

FUNCTION StimaCombinazioni (n, k)
    StimaCombinazioni = Fattoriale(n) / (Fattoriale(k) * Fattoriale(n - k))
END FUNCTION

FUNCTION StimaPermutazioni (n, k)
    StimaPermutazioni = Fattoriale(n) / Fattoriale(n - k)
END FUNCTION

