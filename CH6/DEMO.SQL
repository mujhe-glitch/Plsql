DECLARE
    -- GRANDPARENT BLOCK (GP1)
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== GP1 BLOCK STARTED ===');

    -- ===========================
    -- P1 BLOCK START
    -- ===========================
    DECLARE
        v_num NUMBER;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('--- P1 BLOCK STARTED ---');

        -- =====================
        -- C1 BLOCK START
        -- =====================
        DECLARE
            v_first_name VARCHAR2(50);
        BEGIN
            DBMS_OUTPUT.PUT_LINE('>>> C1 BLOCK STARTED <<<');

            -- This SELECT will cause TOO_MANY_ROWS error
            SELECT first_name INTO v_first_name 
            FROM employees;  -- ensure this table exists and has multiple rows

            DBMS_OUTPUT.PUT_LINE('>>> C1 BLOCK ENDED <<<');
        EXCEPTION
            WHEN TOO_MANY_ROWS THEN
                DBMS_OUTPUT.PUT_LINE('ERROR IN C1 BLOCK: TOO MANY ROWS RETURNED.');
                DBMS_OUTPUT.PUT_LINE('HANDLED INSIDE C1 BLOCK ONLY. NORMAL TERMINATION OF C1.');
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('OTHER ERROR IN C1 BLOCK: ' || SQLERRM);
        END;
        -- =====================
        -- C1 BLOCK END
        -- =====================

        DBMS_OUTPUT.PUT_LINE('BACK TO P1 BLOCK.');

        -- Assigning alphanumerical value to NUMBER variable
        v_num := 'ABC123';  -- this will raise VALUE_ERROR

        DBMS_OUTPUT.PUT_LINE('--- P1 BLOCK ENDED ---');

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('ERROR IN P1 BLOCK.');
            RAISE_APPLICATION_ERROR(-20010, 'P1 BLOCK ERROR: INVALID ASSIGNMENT TO NUMBER VARIABLE.');
    END;
    -- ===========================
    -- P1 BLOCK END
    -- ===========================


    -- ===========================
    -- P2 BLOCK START
    -- ===========================
    DECLARE
        -- In C2’s declaration part, initializing number variable with alphabet → should raise error
        v_invalid NUMBER := 'ABC';
    BEGIN
        DBMS_OUTPUT.PUT_LINE('--- P2 BLOCK STARTED ---');

        -- =====================
        -- C2 BLOCK START
        -- =====================
        DECLARE
            dummy_var NUMBER := 100;
        BEGIN
            DBMS_OUTPUT.PUT_LINE('>>> C2 BLOCK STARTED <<<');
            DBMS_OUTPUT.PUT_LINE('>>> C2 BLOCK ENDED <<<');
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('ERROR IN C2 BLOCK: ' || SQLERRM);
        END;
        -- =====================
        -- C2 BLOCK END
        -- =====================

        DBMS_OUTPUT.PUT_LINE('--- P2 BLOCK ENDED ---');

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20999, 'CHECK VARIABLE DATA TYPE AND ITS VALUE.');
    END;
    -- ===========================
    -- P2 BLOCK END
    -- ===========================


    DBMS_OUTPUT.PUT_LINE('=== GP1 BLOCK ENDED ===');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR IN GP1 BLOCK: ' || SQLERRM);
END;
/
