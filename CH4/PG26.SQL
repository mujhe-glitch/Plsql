/*
G          H
 A        S
  N      E
   E    N
    S  A
     HG   
*/
DECLARE
    T VARCHAR(50) := '&NAME';
    L NUMBER := LENGTH(T);
    C NUMBER := 1;
    MS NUMBER := 0;
BEGIN 
    WHILE C <= L LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(' ',L-C) || CASE WHEN C MOD 2 = 1 THEN UPPER(SUBSTR(T,C,1)) ELSE LOWER(SUBSTR(T,C,1)) END ||
        LPAD(' ',MS) || CASE WHEN C MOD 2=1 THEN LOWER(SUBSTR(T,-C,1)) ELSE UPPER(SUBSTR(T,C,1)) END);
        C := C + 1;
        MS := MS + 2;
    END LOOP;
END;
/