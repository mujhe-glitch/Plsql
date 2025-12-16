-- OPEN CURSOR FOR TWO TIMES EACH TIME PASS VALUE FOR JOB_ID.
-- DECLARE A CURSOR WHICH WILL HOLD DATA OF EMPLOYEES WHO BELONGS TO SUPPLIED JOB_ID.
-- OPEN AND USE CURSOR ATLEAST TWO TIMES. FIRST TIME WITH OPEN CURSOR AND SECOND TIME USING FOR LOOP.
-- FOR THE FIRST TIME DISPLAY BELOW :
-- IT SHOULD DISPLAY LAST_NAME , HIRE_DATE , SALARY , COMMISSION_PCT , TOTAL_PAYMENT COLUMNS.
-- IT SHOULD ALSO DISPLAY COUNT OF EMPLOYEES, WHO WORKS AS SUPPLIED JOB_ID.
-- IT SHOULD ALSO DISPLAY TOTAL OF SALARY AND TOTAL_PAYMENT COLUMNS.
-- FOR THE SECOND TIME DISPLAY BELOW : 
-- DISPLAY FIRST_NAME , JOB_ID , SALARY , MANAGER_ID , DEPARTMENT_ID.
-- IT SHOULD DISPLAY FIRST_NAME AND SALARY FOR THE EMPLOYEE WHO GETS LOWEST SALARY FOR THE SUPPLIED JOB AS SUMMARY.


DECLARE
    v_job_id EMPLOYEES.JOB_ID%TYPE := 'IT_PROG'; -- Example job_id, change as needed

    CURSOR C1(p_job_id EMPLOYEES.JOB_ID%TYPE) IS
        SELECT LAST_NAME, HIRE_DATE, SALARY, COMMISSION_PCT,
               SALARY + NVL(COMMISSION_PCT * SALARY, 0) AS TOTAL_PAYMENT,
               FIRST_NAME, JOB_ID, MANAGER_ID, DEPARTMENT_ID
          FROM EMPLOYEES
         WHERE JOB_ID = p_job_id;

    E1 C1%ROWTYPE;

    v_count NUMBER := 0;
    v_total_salary NUMBER := 0;
    v_total_payment NUMBER := 0;

    
    v_min_salary NUMBER := NULL;
    v_min_name EMPLOYEES.FIRST_NAME%TYPE;

BEGIN
    
    DBMS_OUTPUT.PUT_LINE(RPAD('-',71,'-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('LAST_NAME',15)||
    '  '||LPAD('HIRE_DATE',12)||
    '  '||LPAD('SALARY',12)||
    '  '||LPAD('COMMISSION_PCT',12)||
    '  '||LPAD('TOTAL_PAYMENT',12));
    DBMS_OUTPUT.PUT_LINE(RPAD('-',71,'-'));
    OPEN C1(v_job_id);
    LOOP
        FETCH C1 INTO E1;
        EXIT WHEN C1%NOTFOUND;

        v_count := v_count + 1;
        v_total_salary := v_total_salary + E1.SALARY;
        v_total_payment := v_total_payment + E1.TOTAL_PAYMENT;

        DBMS_OUTPUT.PUT_LINE(RPAD(E1.LAST_NAME,15) || '  ' ||
                             LPAD(E1.HIRE_DATE,12) || '  ' ||
                             LPAD(E1.SALARY,12) || '  ' ||
                             LPAD(NVL(E1.COMMISSION_PCT,0),12) || '  ' ||
                             LPAD(E1.TOTAL_PAYMENT,12));
    END LOOP;
    CLOSE C1;

    DBMS_OUTPUT.PUT_LINE(RPAD('-',63,'-'));
    DBMS_OUTPUT.PUT_LINE('Total Employees: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('Total Salary   : ' || v_total_salary);
    DBMS_OUTPUT.PUT_LINE('Total Payment  : ' || v_total_payment);
    DBMS_OUTPUT.PUT_LINE(RPAD('-',63,'-'));
   

    
    DBMS_OUTPUT.PUT_LINE(RPAD('-',71,'-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('FIRST_NAME',15)||
    '  '||LPAD('JOB_ID',12)||
    '  '||LPAD('SALARY',12)||
    '  '||LPAD('MANAGER_ID',12)||
    '  '||LPAD('DEPARTMENT_ID',13));
    DBMS_OUTPUT.PUT_LINE(RPAD('-',71,'-'));

    v_min_salary := NULL;
    v_min_name := NULL;

    FOR E1 IN C1(v_job_id) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(E1.FIRST_NAME,15) || '  ' ||
                             LPAD(E1.JOB_ID,12) || '  ' ||
                             LPAD(E1.SALARY,12) || '  ' ||
                             LPAD(NVL(E1.MANAGER_ID,0),12) || '  ' ||
                             LPAD(NVL(E1.DEPARTMENT_ID,0),13));

        
        IF v_min_salary IS NULL OR E1.SALARY < v_min_salary THEN
            v_min_salary := E1.SALARY;
            v_min_name := E1.FIRST_NAME;
        END IF;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE(RPAD('-',63,'-'));
    DBMS_OUTPUT.PUT_LINE('Employee with lowest salary: ' || v_min_name || ' (' || v_min_salary || ')');
    DBMS_OUTPUT.PUT_LINE(RPAD('-',63,'-'));
END;
/
