-- ASK FOR TWO NUMBERS AND DISPLAY THEM ALL AND IT'S SUM.

-- START : 5
-- END : 7
-- 5 + 6 + 7 = 18

DECLARE
    N1 NUMBER;
    N2 NUMBER;
    I NUMBER;
    TOTAL NUMBER;
BEGIN
    N1 := &N1;
    N2 := &N2;
    I := N1;
    TOTAL := 0;
    LOOP    
        IF I < N2 THEN 
            DBMS_OUTPUT.PUT(I ||' + ');
        ELSE 
            DBMS_OUTPUT.PUT(I || ' = ');
        END IF;

        TOTAL := TOTAL + I;
        EXIT WHEN I = N2;
        I := I + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE(TOTAL);
END;
/   