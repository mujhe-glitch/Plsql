-- DISPLAY ALL AUTOMORPHIC NUMBERS BETWEEN 1 AND 100. (1,5,6,25,76)
-- 5 => SQUARE : 25 : 2(5) : AUTOMORPHIC
-- 7 => SQUARE : 49 : NOT AUTOMORPHIC


DECLARE
    N1 NUMBER := '&FIRST_NUMBER';
    N2 NUMBER := '&SECOND_NUMBER';
    LEN NUMBER;
    SQR NUMBER;
BEGIN
    FOR I IN N1..N2 LOOP
        SQR := I * I;
        LEN := LENGTH(I);
        IF MOD(SQR,POWER(10,LEN)) = I THEN 
            DBMS_OUTPUT.PUT_LINE(I||' '||SQR);
        END IF;
    END LOOP;
END;
/   

-- ---------------------------------------------------------------------------------------
-- ARMSTRONG NUMBERS BETWEEN : 100 TO 99999 (153 , 370 ... 1634, 8208, 9474 ... 54748 ... 93084)
-- 153 = 1^3 + 5^3 + 3^3 = 1+125+27 = 153
-- 1634 = 1^4 + 6^4 + 3^4 + 4^4 = 1 + 1296 + 81 + 256 = 1634

DECLARE
    S NUMBER;
BEGIN
    FOR I IN 100..99999 LOOP
        S:=0;
        FOR J IN 1..LENGTH(I) LOOP
            S := S + POWER(SUBSTR(I,J,1),LENGTH(I));
        END LOOP;
        IF I = S THEN
            DBMS_OUTPUT.PUT(I||' ');
        END IF;
    END LOOP;
    DBMS_OUTPUT.NEW_LINE;
END;
/


-- DISPLAY PERFECT NUMBER BETWEEN 1 TO 10000.
-- PERFECT NUMBER is a positive integer that is equal to the sum of its positive 
-- proper divisors (excluding number itself)
-- 6 = 1 + 2 + 3 
-- 6  28

DECLARE 
    VAL NUMBER;
BEGIN
    FOR I IN 2..10000 LOOP
        VAL := 0;
        FOR J IN 1..TRUNC(I/2) LOOP
            IF MOD(I,J) = 0 THEN
                VAL := VAL + J;
            END IF;
        END LOOP;
        IF VAL = I THEN 
            DBMS_OUTPUT.PUT_LINE(I);
        END IF;
    END LOOP;
END;
/
