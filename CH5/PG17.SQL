-- ASK FOR 3 DEPARTMENT_ID VALUES.

-- DISPLAY BELOW RESULTS :

-- SRNO.  DEPARTMENT_ID  DEPARTMENT_NAME   SRNO.  FIRST_NAME   SALARY   CUMULATIVE_SALARY

-- 1      20             Marketing         1      Micheal       13000               13000
--                                         2      Pat            6000               19000
										
-- 2      80             Sales             1      Ellen         11000               11000
--                                         2      Eleni         10500               21500
-- 										3      Jonathon       8600               30100
										
-- 3      110            Accounting        1      Shelley       12000               12000
--                                         2      William        8300               20300

DECLARE
    D1 NUMBER := '&ENTER_DEPARTMENT_ID_1 ';
    D2 NUMBER := '&ENTER_DEPARTMENT_ID_2 ';
    D3 NUMBER := '&ENTER_DEPARTMENT_ID_3 ';

    CURSOR C1 IS 
    SELECT E.FIRST_NAME , E.SALARY , D.DEPARTMENT_ID , D.DEPARTMENT_NAME  FROM EMPLOYEES E
    JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID WHERE D.DEPARTMENT_ID IN (D1,D2,D3);
    DEPT_ID NUMBER := NULL;
    SRNO_D NUMBER := 0;
    SRNO_E NUMBER := 0;
    CUM_SAL NUMBER :=0;
    E1 C1%ROWTYPE;
BEGIN 
    DBMS_OUTPUT.PUT_LINE(RPAD('-',100,'-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('SRNO',5)||'  '
    ||LPAD('DEPARTMENT_ID',10)||'  '
    ||RPAD('DEPARTMENT_NAME',20)||'  '
    ||LPAD('SRNO.',5)||'  '
    ||RPAD('FIRST_NAME',15)||'  '
    ||LPAD('SALARY',12)||'  '
    ||LPAD('CUMULATIVE_SALARY',20));
    DBMS_OUTPUT.PUT_LINE(RPAD('-',100,'-'));
    OPEN C1;
    LOOP
        FETCH C1 INTO E1;
        EXIT WHEN C1%NOTFOUND;
        IF DEPT_ID IS NULL OR  DEPT_ID != E1.DEPARTMENT_ID THEN
            IF SRNO_D <> 0 THEN 
                DBMS_OUTPUT.PUT_LINE(NULL);
            END IF;
            DEPT_ID := E1.DEPARTMENT_ID;
            SRNO_D := SRNO_D + 1;
            SRNO_E := 0;
            CUM_SAL := 0;
            DBMS_OUTPUT.PUT(LPAD(SRNO_D,5)||'  '
            ||LPAD(E1.DEPARTMENT_ID,10)||'  '
            ||RPAD(E1.DEPARTMENT_NAME,20));
        END IF;
        SRNO_E := SRNO_E + 1;
        CUM_SAL := CUM_SAL + E1.SALARY;
        DBMS_OUTPUT.PUT_LINE(CASE WHEN SRNO_E <> 1 THEN RPAD(' ',39) END||'  '
        ||LPAD(SRNO_E,5)||'  '
        ||RPAD(E1.FIRST_NAME,15)||'  '
        ||LPAD(E1.SALARY,12)||'  '
        ||LPAD(CUM_SAL,20));
    END LOOP;
    CLOSE C1;
END;
/