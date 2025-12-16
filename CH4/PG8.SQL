-- ASK FOR TWO NUMBERS AND DISPLAY IT'S SUM, COUNT AND AVERAGE.
-- N1 : 5
-- N2 : 7
-- 7 + 6 + 5 = 18
-- COUNT : 3
-- AVERAGE : 6
-- N1 : 10
-- N2 : 7 
-- 10 + 9 + 8 + 7 = 34
-- COUNT : 4
-- AVERAGE : 8.5


DECLARE
    N1 NUMBER;
    N2 NUMBER;
    I NUMBER;
    TOTAL NUMBER;
    C NUMBER;
    A NUMBER;
BEGIN
    N1 := &N1;
    N2 := &N2;
    TOTAL := 0;
    A := 0;
    C := 0;
    IF N1 <= N2 THEN 
        I := N1;
        LOOP 
            DBMS_OUTPUT.PUT(I || ' + ');
            TOTAL := TOTAL + I;
            C := C + 1;
            EXIT WHEN I = N2;
            -- DBMS_OUTPUT.PUT(I || ' + ');
            I := I + 1;
        END LOOP;
    ELSE 
        I := N1;
        LOOP 
            DBMS_OUTPUT.PUT(I || ' + ');
            TOTAL := TOTAL + I ;
            C := C + 1;
            EXIT WHEN I = N2;
            I := I + 1;
        END LOOP;
    END IF;
    A := TOTAL / C;
    DBMS_OUTPUT.PUT_LINE(' = ' || TOTAL);
    DBMS_OUTPUT.PUT_LINE('COUNT : ' || C);
    DBMS_OUTPUT.PUT_LINE('AVG : ' || A);
    
    END;
/