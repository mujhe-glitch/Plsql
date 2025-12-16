DECLARE
    v_input     VARCHAR2(100) := 'mADHUsudaN SOneJi';
    v_original  VARCHAR2(100);
BEGIN
    v_original := v_input;    -- keep original

    format_fullname(v_input); -- procedure modifies v_input

    DBMS_OUTPUT.PUT_LINE('Original Name     : ' || SUBSTR(v_original, 1, INSTR(v_original, ' ') - 1));
    DBMS_OUTPUT.PUT_LINE('Original Surname  : ' || SUBSTR(v_original, INSTR(v_original, ' ') + 1));
    DBMS_OUTPUT.PUT_LINE('New Name          : ' || SUBSTR(v_input, 1, INSTR(v_input, ' ') - 1));
    DBMS_OUTPUT.PUT_LINE('New Surname       : ' || SUBSTR(v_input, INSTR(v_input, ' ') + 1));
END;
/



CREATE OR REPLACE PROCEDURE format_fullname(p_fullname IN OUT VARCHAR2) 
IS
    v_name     VARCHAR2(50);
    v_surname  VARCHAR2(50);

    v_new_name     VARCHAR2(50);
    v_new_surname  VARCHAR2(50);

BEGIN
    -- Split name and surname
    v_name := SUBSTR(p_fullname, 1, INSTR(p_fullname, ' ') - 1);
    v_surname := SUBSTR(p_fullname, INSTR(p_fullname, ' ') + 1);

    -- NAME: first & last letter Capital, middle small
    v_new_name :=
          UPPER(SUBSTR(v_name, 1, 1)) ||
          LOWER(SUBSTR(v_name, 2, LENGTH(v_name) - 2)) ||
          UPPER(SUBSTR(v_name, -1));

    -- SURNAME: first & last letter small, mid CAPITAL
    v_new_surname :=
          LOWER(SUBSTR(v_surname, 1, 1)) ||
          UPPER(SUBSTR(v_surname, 2, LENGTH(v_surname) - 2)) ||
          LOWER(SUBSTR(v_surname, -1));

    -- Update IN OUT parameter
    p_fullname := v_new_name || ' ' || v_new_surname;

END;
/
