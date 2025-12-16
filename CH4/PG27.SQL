/*
1       9
 2     8
  3   7
   4 6
    5
   4 6
  3   7
 2     8
1       9
*/
DECLARE
    n NUMBER := 9; 
    i NUMBER := 1;
    spaces NUMBER;
BEGIN
    WHILE i <= (n+1)/2 LOOP
        spaces := i - 1;
        
            DBMS_OUTPUT.PUT_LINE(LPAD(' ', spaces) || i || 
            LPAD(' ', (n - 2*i + 1)) || 
            CASE WHEN i <> (n+1)/2 THEN (n - i + 1) ELSE '' END);
        i := i + 1;
    END LOOP;

    i := (n+1)/2 - 1;
    WHILE i >= 1 LOOP
        spaces := i - 1;
        DBMS_OUTPUT.PUT_LINE(
            LPAD(' ', spaces) || i || 
            LPAD(' ', (n - 2*i + 1)) || 
            (n - i + 1)
        );
        i := i - 1;
    END LOOP;
END;
/
