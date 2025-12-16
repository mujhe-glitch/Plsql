/*ASK FOR TWO NUMBER IF USER INPUT 5  AND SECOND NUMBER 7
SO DISPLAY 5 6 7 ALL THREE TABLE 
IN PLSQL 
*/
DECLARE 
    N1 NUMBER := '&NUMBER1';
    N2 NUMBER := '&NUMBER2';
    -- N3 NUMBER := 1;
    -- N4 NUMBER := 10;
BEGIN 
    FOR I IN N1..N2 LOOP
        FOR J IN 1 .. 10 LOOP
            DBMS_OUTPUT.PUT_LINE(I||' * '||J||' = '||(I*J));
        END LOOP;
        DBMS_OUTPUT.PUT_LINE('-----------------------');
    END LOOP;
END;
/