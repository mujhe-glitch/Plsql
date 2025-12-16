-- REM 5 TO 1
-- DECLARE
--     C NUMBER := 5;
-- BEGIN
--     LOOP
--         DBMS_OUTPUT.PUT_LINE(C);
--         IF C = 1 THEN
--             EXIT;
--         END IF;
--         C := C - 1;
--     END LOOP;
-- END;
-- /

DECLARE
    C NUMBER := 5;
BEGIN
    LOOP 
        DBMS_OUTPUT.PUT_LINE(C);
        CASE WHEN C = 1 THEN 
            EXIT;
        ELSE 
            C := C - 1;
        END CASE;
    END LOOP;
END;
/