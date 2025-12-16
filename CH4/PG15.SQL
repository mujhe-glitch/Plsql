-- GANESH
-- ANESH
-- NESH
-- ESH
-- SH
-- H

DECLARE
    T VARCHAR(50);
    C NUMBER := 1;
BEGIN
    T := '&NAME';
    WHILE C <= LENGTH(T) LOOP
        DBMS_OUTPUT.PUT_LINE(SUBSTR(T,C));
        C := C + 1;
    END LOOP;
END;
/