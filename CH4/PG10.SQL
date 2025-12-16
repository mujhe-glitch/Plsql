-- ASK FOR TWO NUMMBER : 4 9 
-- 4 5 6 7 8 9 

DECLARE
    N1 NUMBER;
    N2 NUMBER;
BEGIN 
    N1 := &N1;
    N2 := &N2;
    WHILE N1 <=N2 LOOP
        DBMS_OUTPUT.PUT_LINE(N1);
        N1 := N1 + 1;
    END LOOP;
END;
/