/*

G
A
N
E
S
H



G
 A
  N
   E
    S
     H

*/

DECLARE
    T VARCHAR(50);
    L NUMBER;
    C NUMBER := 1;
    S VARCHAR(10);
BEGIN
    T := '&NAME';
    WHILE C <= LENGTH(T) LOOP    
        DBMS_OUTPUT.PUT_LINE(SUBSTR(T,C,1));
        C := C + 1;
    END LOOP;
END;
/