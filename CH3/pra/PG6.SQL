-- ASK FOR NAME AND BIRTHDATE FOR TWO PERSONS. DISPLAY MESSAGE LIKE THIS : 
-- Devanshi (20-JAN-02) is older than Kalp (30-AUG-05).

DECLARE
    N1 VARCHAR(50);
    N2 VARCHAR(50);
    DOB1 DATE;
    DOB2 DATE;
BEGIN
    N1 := '&NAME1';
    DOB1 := TO_DATE('&DATE_OF_BIRTH','DD-MON-YY');
    N2 := '&NAME2';
    DOB2 := TO_DATE('&DATE_OF_BIRTH','DD-MON-YY');

    CASE WHEN DOB1 < DOB2 THEN
        DBMS_OUTPUT.PUT_LINE(N1 || '(' || DOB1 || ')' || ' is older than  ' || N2 || '(' || DOB2 ||')');
    ELSE
        DBMS_OUTPUT.PUT_LINE(N2 || '(' || DOB2 || ')' || ' is older than  ' || N1 || '(' || DOB1 ||')');
    END CASE;
END;
/