/*
DECLARE NESTED BLOCKS : B1 , B2 AND B3

B1 : X VARIABLE

B2 : Y VARIABLE

B3 : Z VARIABLE

B1 : DISPLAY X AND SQUARE OF X

B2 : DISPLAY X + Y

B3 : DISPLAY X * Y * Z

B2 : DISPLAY X / Y

B1 : DISPLAY CUBE OF X

B1 : DISPLAY SUM OF VARIABLE Y AND Z (USE BIND/HOST VARIABLES)
*/

DECLARE 
    X NUMBER := 2;
    Y_B1 NUMBER;
    Z_B1 NUMBER;
BEGIN 
    DBMS_OUTPUT.PUT_LINE('B1 : X = ' || X);
    DECLARE
        Y NUMBER := 3;
        BEGIN 
            Y_B1 := Y;
            DBMS_OUTPUT.PUT_LINE('B2 : X + Y = ' || (X+Y));
            DECLARE 
                Z NUMBER := 4;
            BEGIN 
                Z_B1 := Z;
                DBMS_OUTPUT.PUT_LINE('B3 : X*Y*Z = ' || (X*Y*Z));
            END;
        DBMS_OUTPUT.PUT_LINE('B2 : X/Y = ' || (X/Y));
        END;
    DBMS_OUTPUT.PUT_LINE('B1 : CUBE X :- '|| POWER(X,3));
    DBMS_OUTPUT.PUT_LINE('B1 : SUM OF Y AND Z :- '||(Y_B1+Z_B1));
END;
/