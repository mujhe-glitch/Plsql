-- SOLVE IT USING SINGLE LOOP.
-- ASK FOR TWO NUMBERS : 4  14
-- Q 1 -> DISPLAY ALL WHICH ARE DIVISIBLE BY 3
-- Q 2 -> SUM ALL EVEN NUMBERS
-- Q 3 -> AVERAGE ALL WHICH ARE DIVISIBLE BY 5
-- DIVIBLE BY 3 : 6 9 12 
-- SUM OF EVEN : 54
-- AVG : 7.5

DECLARE
    N1 NUMBER := &N1;
    N2 NUMBER := &N2;  
    I NUMBER;
    SUM_E NUMBER := 0;
    SUM_D5 NUMBER := 0;
    CNT_D5 NUMBER := 0;
BEGIN
    I := N1;
    DBMS_OUTPUT.PUT('DEVIDE BY 3 : ');
    LOOP
        IF MOD(I,3) = 0 THEN  
            DBMS_OUTPUT.PUT(I || ' ');
        END IF;

        IF MOD(I,2) = 0 THEN 
            SUM_E := SUM_E + I;
        END IF;
        
        IF MOD(I,5) = 0 THEN 
            SUM_D5 := SUM_D5 + I;
            CNT_D5 := CNT_D5 + 1;
        END IF;

        EXIT WHEN I = N2;
        I := I +1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE(NULL);
    DBMS_OUTPUT.PUT_LINE('SUM OF EVEN : '||SUM_E);
    DBMS_OUTPUT.PUT_LINE('AVG BY 5 : ' || (SUM_D5 / CNT_D5));
END;
/