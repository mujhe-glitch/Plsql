-- ASK FOR NAME : GANESH
-- G                        
-- GA                         
-- GAN
-- GANE
-- GANES
-- GANESH                   

DECLARE
    T VARCHAR(50);
    C NUMBER := 1;
BEGIN
    T := '&NAME';
    WHILE C <= LENGTH(T) LOOP
        DBMS_OUTPUT.PUT_LINE(SUBSTR(T,1,C));
        C := C + 1;
    END LOOP;
END;
/