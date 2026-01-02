CREATE OR REPLACE PROCEDURE FORMAT_FULLNAME_WHILE(p_fullname IN OUT VARCHAR2)
IS
    v_len    NUMBER;
    v_i      NUMBER := 1;
    v_char   CHAR(1);
    v_result VARCHAR2(200) := '';
BEGIN
    v_len := LENGTH(p_fullname);

    WHILE v_i <= v_len LOOP

        v_char := SUBSTR(p_fullname, v_i, 1);

        -- If length is EVEN
        IF MOD(v_len, 2) = 0 THEN
            IF MOD(v_i, 2) = 0 THEN
                v_result := v_result || UPPER(v_char);
            ELSE
                v_result := v_result || LOWER(v_char);
            END IF;

        -- If length is ODD
        ELSE
            IF MOD(v_i, 2) = 1 THEN
                v_result := v_result || UPPER(v_char);
            ELSE
                v_result := v_result || LOWER(v_char);
            END IF;
        END IF;

        v_i := v_i + 1;

    END LOOP;

    p_fullname := v_result;
END;
/

SET SERVEROUTPUT ON

DECLARE
    v_name VARCHAR2(50) := 'mADHUsudaN SOneJi';
BEGIN
    FORMAT_FULLNAME_WHILE(v_name);
    DBMS_OUTPUT.PUT_LINE(v_name);
END;
/














CREATE OR REPLACE PROCEDURE ADD_ORDER
(
    p_item   IN ORDERS.ITEM%TYPE   DEFAULT 'SANDWICH',
    p_style  IN ORDERS.STYLE%TYPE  DEFAULT 'GRILLED',
    p_cheese IN ORDERS.CHEESE%TYPE DEFAULT 'SINGLE'
)
IS
    v_item   ORDERS.ITEM%TYPE   := UPPER(p_item);
    v_style  ORDERS.STYLE%TYPE  := UPPER(p_style);
    v_cheese ORDERS.CHEESE%TYPE := UPPER(p_cheese);
BEGIN
    -- Validation for SANDWICH
    IF v_item = 'SANDWICH' THEN
        IF v_style NOT IN ('GRILLED', 'NON-GRILLED')
           OR v_cheese NOT IN ('SINGLE', 'DOUBLE') THEN
            RAISE_APPLICATION_ERROR(
                -20001,
                'INVALID SANDWICH COMBINATION'
            );
        END IF;

    -- Validation for PIZZA
    ELSIF v_item = 'PIZZA' THEN
        IF v_style NOT IN ('BAKED', 'NON-BAKED')
           OR v_cheese NOT IN ('BURST', 'NON-BURST') THEN
            RAISE_APPLICATION_ERROR(
                -20002,
                'INVALID PIZZA COMBINATION'
            );
        END IF;

    ELSE
        RAISE_APPLICATION_ERROR(
            -20003,
            'INVALID ITEM. ONLY SANDWICH OR PIZZA ALLOWED'
        );
    END IF;

    -- Insert if valid
    INSERT INTO ORDERS (ITEM, STYLE, CHEESE)
    VALUES (v_item, v_style, v_cheese);

END;
/


BEGIN
    -- 1️⃣ No parameter (all defaults)
    ADD_ORDER;

    -- 2️⃣ Single parameter (positional)
    ADD_ORDER('PIZZA');

    -- 3️⃣ Two parameters (positional)
    ADD_ORDER('PIZZA', 'BAKED');

    -- 4️⃣ All three parameters (positional)
    ADD_ORDER('PIZZA', 'BAKED', 'BURST');

    -- 5️⃣ Named association
    ADD_ORDER(p_item => 'SANDWICH', p_cheese => 'DOUBLE');

    -- 6️⃣ Combination style
    ADD_ORDER('PIZZA', p_cheese => 'NON-BURST');

    COMMIT;
END;
/
