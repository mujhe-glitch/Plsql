-- REM ASK FOR TWO NUMBERS : 9  3
-- REM 9 8 7 6 5 4 3
-- REM ASK FOR TWO NUMBERS : 4 7
-- REM 4 5 6 7

DECLARE
    N1 NUMBER;
    N2 NUMBER;
BEGIN
    N1 := &N1;
    N2 := &N2;
    IF N1 > N2 THEN 
        WHILE N1 >= N2 LOOP
            DBMS_OUTPUT.PUT_LINE(N1);
            N1 := N1 - 1;
        END LOOP;
    ELSE
        WHILE N2 >= N1 LOOP
            DBMS_OUTPUT.PUT_LINE(N1);
            N1 := N1 + 1;
        END LOOP;
    END IF;
END;
/