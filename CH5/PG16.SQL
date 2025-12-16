-- ASK FOR STARTING DATE AND ENDING DATE.

-- DECLARE A CURSOR WHICH WILL HOLD DATA OF EMPLOYEES WHO BELONGS TO SUPPLIED DATE RANGE IN ASCENDING 
-- ORDER OF HIRE_DATE COLUMN.

-- IT SHOULD DISPLAY SRNO. , LAST_NAME , HIRE_DATE , DAY DIFFERENCE (AFTER HOW MANY DAYS THIS EMPLOYEE IS HIRED)

-- SAMPLE RESULT : 

-- ==================================================================
-- SRNO.    FIRST_NAME               HIRE_DATE         DAY_DIFFERENCE
-- ==================================================================
--  1    Steven                   01-JAN-91           0
-- 	2    Neena                    15-JAN-91          14
-- 	3    Diana                    20-JAN-92         369
-- ==================================================================

DECLARE
    CURSOR C1 (STDT DATE , ENDT DATE)
    IS SELECT FIRST_NAME , HIRE_DATE 
    FROM EMPLOYEES 
    WHERE HIRE_DATE BETWEEN STDT AND ENDT
    ORDER BY HIRE_DATE;
    OLDDT DATE;
    DD NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE(RPAD('-',48,'-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('SRNO',5)||'   '
    ||RPAD('FIRST_NAME',15)||'   '
    ||RPAD('HIRE_DATE',10)||'   '
    ||LPAD('DAYS_DIFF',9));
    DBMS_OUTPUT.PUT_LINE(RPAD('-',48,'-'));
    FOR ER IN C1('&STDT','&ENDT') LOOP
        DD := TRUNC(ER.HIRE_DATE - OLDDT);
        DBMS_OUTPUT.PUT_LINE(RPAD(C1%ROWCOUNT,5)||
        '   '||RPAD(ER.FIRST_NAME,15)||'   '
        ||RPAD(ER.HIRE_DATE,10)||'   '||
        LPAD(NVL(DD,0),9));
        OLDDT := ER.HIRE_DATE;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE(RPAD('-',48,'-'));
END;
/ 