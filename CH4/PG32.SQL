-- ASK FOR A NUMBER : 10
-- DISPLAY FIBONACCI NUMBER SERIES OF 10 NUMBERS.
-- 0 1 1 2 3 5 8 13 21 34

DECLARE
    N NUMBER := '&NUMBER';
    F NUMBER := 0;
    S NUMBER := 1;
    T NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE(F);
    DBMS_OUTPUT.PUT_LINE(S);
    FOR I IN 3..N LOOP
        T := F + S;
        DBMS_OUTPUT.PUT_LINE(T);
        F:=S;
        S:=T;
    END LOOP;
END;
/


--FIND PRIME NUMBERS BETWEEN 1 AND 100.
DECLARE 
    N1 NUMBER := '&FIRST_NUMBER';
    N2 NUMBER := '&SECOND_NUMBER';
    F NUMBER := 0;
BEGIN
    FOR I IN N1..N2 LOOP
        IF I > 1 THEN 
            F := 1;
            FOR J IN 2..FLOOR(SQRT(I)) LOOP
                IF MOD(I,J) = 0 THEN 
                    F := 0;
                END IF;
            END LOOP;
            IF F = 1 THEN 
                DBMS_OUTPUT.PUT_LINE(I);
            END IF;
        END IF;
    END LOOP;
END;
/