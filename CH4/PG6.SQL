-- ASK FOR TWO NUMBERS AND ORDER. ORDER MAY BE A FOR ASCENDING OR D FOR DESCENDING.
-- REM FIRST NUMBER : 5
-- REM SECOND NUMBER : 9
-- REM ORDER : D
-- 9 8 7 6 5

-- REM FIRST NUMBER : 8
-- REM SECOND NUMBER : 4
-- REM ORDER : A
-- 4 5 6 7 8

DECLARE
    FNO NUMBER;
    LNO NUMBER;
    N CHAR;
    I NUMBER;
BEGIN
    FNO := &ENTER_FIRST_NUMBER;
    LNO := &ENTER_LAST_NUMBER;
    N := '&ENTER_THE_CHAR';

    IF N = 'A' THEN 
        IF FNO <= LNO THEN
            I := FNO;
            LOOP 
                DBMS_OUTPUT.PUT(I || ' ');
                I := I + 1;
                EXIT WHEN I > LNO;
            END LOOP;
        ELSE
            I := LNO;
            LOOP
                DBMS_OUTPUT.PUT(I || ' ');
                I := I + 1;
                EXIT WHEN I > FNO;
            END LOOP;
        END IF;
    ELSE 
        IF FNO >= LNO THEN 
            I := FNO ;
            LOOP 
                DBMS_OUTPUT.PUT(I || ' ');
                I := I - 1;
                EXIT WHEN I < LNO;
            END LOOP;
        ELSE 
            I := LNO;
            LOOP 
                DBMS_OUTPUT.PUT(I || ' ');
                I := I - 1;
                EXIT WHEN I < FNO;
            END LOOP;
        END IF;
    END IF;
    DBMS_OUTPUT.PUT_LINE(NULL);
END;
/ 