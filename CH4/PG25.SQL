/*
G          H
 A        S
  N      E
   E    N
    S  A
     HG
*/
DECLARE
    T  VARCHAR(50) := '&NAME';   
    L  NUMBER := LENGTH(T);
    C  NUMBER := 1;
    MS NUMBER := (L*2 - 2);
BEGIN
    WHILE C <=L LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(' ',C-1) || SUBSTR(T,C,1) || LPAD(' ',MS) 
        || SUBSTR(T,L-C+1,1));
        C := C +1;
        MS := MS - 2;
    END LOOP;
END;
/