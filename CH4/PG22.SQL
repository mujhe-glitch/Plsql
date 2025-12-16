/*REM HOLE DIAMOND

   GANESHGANESH
   GANES  ANESH
   GANE    NESH
   GAN      ESH
   GA        SH
   G          H
   GA        SH
   GAN      ESH
   GANE    NESH
   GANES  ANESH
   GANESHGANESH
*/
DECLARE
    T VARCHAR(50) := '&NAME';
    L NUMBER := LENGTH(T);
    C NUMBER := 1;
    S NUMBER;
BEGIN
    WHILE C <= L LOOP
        S := (C - 1)*2;
        DBMS_OUTPUT.PUT_LINE(SUBSTR(T,1,L-C+1)||RPAD(' ',S)||SUBSTR(T,C));
        C := C+1;
    END LOOP;
    C := L-1;
    WHILE C >= 1 LOOP
        S := (C-1)*2;
        DBMS_OUTPUT.PUT_LINE(SUBSTR(T,1,L-C+1) || RPAD(' ',S) || SUBSTR(T,C));
        C := C - 1;
    END LOOP;
END;
/
