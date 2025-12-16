-- DECLARE A CURSOR WHICH WILL DISPLAY FULL NAME , COUNTRY_NAME ,
--  SALARY , CUMULATIVE_SALARY FOR THOSE WHO WORKS IN Seattle.


DECLARE
    CURSOR C1 IS 
        SELECT E.FIRST_NAME, E.LAST_NAME, E.SALARY, L.CITY 
        FROM EMPLOYEES E 
        JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
        JOIN LOCATIONS L ON D.LOCATION_ID = L.LOCATION_ID
        WHERE L.CITY = 'Seattle'; 

    FNM EMPLOYEES.FIRST_NAME%TYPE;
    LNM EMPLOYEES.LAST_NAME%TYPE;
    SAL EMPLOYEES.SALARY%TYPE;
    CNAME LOCATIONS.CITY%TYPE;
    E1 C1%ROWTYPE;
    SRNO NUMBER := 0;
    TOT_SAL NUMBER := 0;
BEGIN
    OPEN C1;
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 92, '-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('SRNO', 5) ||
                         RPAD('FULL NAME', 30) ||
                         RPAD('CITY', 25) ||
                         LPAD('SALARY', 12) ||
                         LPAD('CUMULATIVE SALARY', 20));
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 92, '-'));

    LOOP
        FETCH C1 INTO E1;
        EXIT WHEN C1%NOTFOUND;

        FNM := E1.FIRST_NAME;
        LNM := E1.LAST_NAME;
        SAL := E1.SALARY;
        CNAME := E1.CITY;

        SRNO := SRNO + 1;
        TOT_SAL := TOT_SAL + SAL;

        DBMS_OUTPUT.PUT_LINE(RPAD('-', 92, '-'));
        DBMS_OUTPUT.PUT_LINE(RPAD(SRNO, 5) ||
                             RPAD(FNM || ' ' || LNM, 30) ||
                             RPAD(CNAME, 25) ||
                             LPAD(SAL, 12) ||
                             LPAD(TOT_SAL, 20));
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 92, '-'));
    END LOOP;

    CLOSE C1;
END;
/
