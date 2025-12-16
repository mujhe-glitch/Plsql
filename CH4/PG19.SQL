
   GANESHGANESH
	ANESHGANES   
	 NESHGANE
	  ESHGAN
	   SHGA	  
        HG


DECLARE
    T VARCHAR(50);
    L NUMBER;
    C NUMBER := 1;
BEGIN
    T := '&NAME';
    L := LENGTH(T);
    WHILE C <= L LOOP
        DBMS_OUTPUT.PUT_LINE(LPAD(SUBSTR(T||T,C+1,L-C),C+1)||SUBSTR(T || T,1,C+1));
        C := C + 1;
    END LOOP;
END;
/