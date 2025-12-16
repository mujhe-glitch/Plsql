-- REM ASK 2 NUMBER AND DISPLAY ALL BETWEEN NUMBER 

-- DECLARE
--     FNO NUMBER := &FIRST_NO;
--     LNO NUMBER := &LAST_NO;
-- BEGIN
--     LOOP 
--         EXIT WHEN FNO = LNO + 1;
--         DBMS_OUTPUT.PUT_LINE(FNO);
--         FNO := FNO +1;
--     END LOOP;
-- END;
-- /

DECLARE
    FNO NUMBER := &FIRST_NO;
    LNO NUMBER := &LAST_NO;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE(FNO);
        -- FNO := FNO +1;
        CASE WHEN FNO := LNO + 1 THEN
            EXIT;
        ELSE
              FNO := FNO +1;
        END CASE;
    END LOOP;
END;
/