-- ask for string and display it start with vowel of consonent 

DECLARE
    N1 VARCHAR(100);
    FC CHAR(1);
BEGIN
    N1 := '&ENTER_THE_STRING';
    FC := UPPER(SUBSTR(N1,1,1));

    IF FC IN ('A','E','O','I','U') THEN 
        DBMS_OUTPUT.PUT_LINE('START WITH VOWEL');
    ELSE
        DBMS_OUTPUT.PUT_LINE('START WITH CONSONANT');
    END IF;
END;
/