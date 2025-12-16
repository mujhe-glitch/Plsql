-- ASK FOR NAME :


-- GANESH   
--  ANESH   
--   NESH
--    ESH
--     SH
--      H
DECLARE
    T VARCHAR(50);
    C NUMBER := 1;
BEGIN
    T := '&NAME';
    WHILE C <= LENGTH(T) LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(SUBSTR(T,C),LENGTH(T)));
        C := C + 1;
    END LOOP;
END;
/