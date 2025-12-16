--      H  
--     SH  
--    ESH  
--   NESH
--  ANESH
-- GANESH

DECLARE
    T VARCHAR(50);
    LEN NUMBER;
    I NUMBER;
BEGIN
    T := '&NAME';
    LEN := LENGTH(T);
    I := LEN;
    WHILE I >= 1 LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(SUBSTR(T,I),LEN));
        I := I - 1;
    END LOOP;
END;
/