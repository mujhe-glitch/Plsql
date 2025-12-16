/*
1
22
333
4444
55555
*/
BEGIN
    FOR I IN 1..5 LOOP
        FOR J IN 1..I LOOP
            DBMS_OUTPUT.PUT(I);
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(NULL);
    END LOOP;
END;
/


/*
    1
   12
  123
 1234
12345   
*/
BEGIN
    FOR I IN 1..5 LOOP
        DBMS_OUTPUT.PUT(LPAD(' ', 5 - I));
        FOR J IN 1..I LOOP
            DBMS_OUTPUT.PUT(J);
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(NULL);
    END LOOP;
END;
/

/*
54321
 4321
  321
   21
    1
*/

BEGIN
    FOR I IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT(LPAD(' ',5-I));
        FOR J IN REVERSE 1..I LOOP
            DBMS_OUTPUT.PUT(J);
        END LOOP;
    DBMS_OUTPUT.PUT_LINE(NULL);
    END LOOP;
END;
/
/*
5
45
345
2345
12345
*/
BEGIN
    FOR I IN 1 .. 5 LOOP
        FOR J IN (6-I) .. 5 LOOP
            DBMS_OUTPUT.PUT(J);
        END LOOP;
    DBMS_OUTPUT.PUT_LINE(NULL);
    END LOOP;
END;
/
/*
    1
   222
  33333
 4444444
555555555
 4444444
  33333
   222
    1
*/
BEGIN
    FOR I IN 1..5 LOOP
        DBMS_OUTPUT.PUT(LPAD(' ',5-I)); 
        FOR J IN 1..(2*I-1) LOOP
            DBMS_OUTPUT.PUT(I);
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(NULL);   
    END LOOP;
    FOR I IN REVERSE 1..5-1 LOOP
        DBMS_OUTPUT.PUT(LPAD(' ',5-I));
        FOR J IN 1..(2*I-1) LOOP
            DBMS_OUTPUT.PUT(I);
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(NULL);
    END LOOP;
END;
/


/*
A
BB
CCC
DDDD
EEEEE
*/
DECLARE
    N VARCHAR(1);
BEGIN
    FOR I IN 1 .. 5 LOOP
        N := CHR(64+I);
        DBMS_OUTPUT.PUT_LINE(RPAD(N,I,N));
    END LOOP;
END;
/

/*
A
ab
ABC
abcd
ABCDE
*/
DECLARE
    N VARCHAR(50);
BEGIN
    FOR I IN 1 .. 5 LOOP
        N := ' ';
        FOR J IN 1..I LOOP
            IF MOD(I,2) = 1 THEN
                N := N || CHR(64+J);
            ELSE
                N := N || CHR(96+J);
            END IF;
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(N);
    END LOOP;
END;
/

/*
AbCdE
 BcDe
  CdE
   De
    E
*/
DECLARE 
    N VARCHAR(20);
    N1 NUMBER := 5;
BEGIN 
    FOR I IN 0..N1-1 LOOP
        N := LPAD(' ',I);
        FOR J IN I+1..N1 LOOP 
            IF MOD(J,2) = 1 THEN
                N := N || CHR(64 + J);
            ELSE
                N := N || CHR(96+J);
            END IF;
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(N);
    END LOOP;
END;
/ 
	
/*
    *
   * *
  *   *
 *     *
*       *
 *     *
  *   *
   * *
    *
*/
DECLARE
    N VARCHAR(10):= '';
    N1 NUMBER := 5;
BEGIN
    FOR I IN 1..N1 LOOP
        N := RPAD(' ',N-I)||'*';
        IF I > 1 THEN
            N:= N || RPAD(' ',2*I-3) || '*';
        END IF;
        DBMS_OUTPUT.PUT_LINE(N);
    END LOOP;
    FOR I IN REVERSE 1..N1-1    
        N := RPAD(' ',N-I)||'*';
        IF I > 1 THEN 
            N := N || RPAD(' ',2*I-3) || '*';
        END IF;
        DBMS_OUTPUT.PUT_LINE(N);
    END LOOP;
END;
/ 

/*
I LOVE MY INDIA 

I

LOVE
LOVE
LOVE
LOVE

MY
MY

INDIA
INDIA
INDIA
INDIA
INDIA
*/

DECLARE 
    T VARCHAR(100) := '&ENTER_YOUT_STRING' || ' ';
    S1 NUMBER := INSTR(T,' ');
    S2 NUMBER;
    WL NUMBER := S1 - 1;
    W VARCHAR(100) := SUBSTR(T,1,WL);
BEGIN
    WHILE S1 <> 0 LOOP
        FOR X IN 1..WL LOOP
            DBMS_OUTPUT.PUT_LINE(W);
        END LOOP;
        DBMS_OUTPUT.NEW_LINE;
        S2 := INSTR(T,' ',S1+1);
        WL := S2 - S1 - 1;
        W := SUBSTR(T,S1+1,WL);
        S1 := S2;
    END LOOP;
END;
/