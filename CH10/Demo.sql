CREATE OR REPLACE TRIGGER TRG_PERSINFO
BEFORE INSERT OR UPDATE ON PERSINFO
FOR EACH ROW
DECLARE
    v_aadhar_digits VARCHAR2(20);
    v_pan_clean     VARCHAR2(20);
BEGIN

    ---------------------------------------------------
    -- AADHAR VALIDATION
    ---------------------------------------------------

    -- Remove everything except digits
    v_aadhar_digits := REGEXP_REPLACE(:NEW.AADHARNO, '[^0-9]', '');

    -- Check length = 12 digits
    IF LENGTH(v_aadhar_digits) != 12 THEN
        RAISE_APPLICATION_ERROR(-20001, 
        'Invalid Aadhar Number. Must contain exactly 12 digits.');
    END IF;

    -- Format as XXXX-XXXX-XXXX
    :NEW.AADHARNO :=
          SUBSTR(v_aadhar_digits,1,4) || '-' ||
          SUBSTR(v_aadhar_digits,5,4) || '-' ||
          SUBSTR(v_aadhar_digits,9,4);


    ---------------------------------------------------
    -- PAN VALIDATION
    ---------------------------------------------------

    -- Remove special characters
    v_pan_clean := UPPER(REGEXP_REPLACE(:NEW.PANCARDNO, '[^A-Za-z0-9]', ''));

    -- Length must be 10
    IF LENGTH(v_pan_clean) != 10 THEN
        RAISE_APPLICATION_ERROR(-20002,
        'Invalid PAN. Must be 10 characters.');
    END IF;

    -- Check pattern: 5 Alphabets + 4 Digits + 1 Alphabet
    IF NOT REGEXP_LIKE(v_pan_clean, '^[A-Z]{5}[0-9]{4}[A-Z]{1}$') THEN
        RAISE_APPLICATION_ERROR(-20003,
        'Invalid PAN format. Example: ABCDE1234F');
    END IF;

    -- Assign cleaned PAN back
    :NEW.PANCARDNO := v_pan_clean;

END;
/
