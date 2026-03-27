--SET SERVEROUTPUT ON;
DECLARE
--    V_NUMBER BINARY_FLOAT NOT NULL := 50.24f;
--    V_DATE DATE NOT NULL := SYSDATE;
--    V_DATE DATE NOT NULL := '22-NOV-18 18:24:15';
--    V_DATE TIMESTAMP(3) NOT NULL := SYSTIMESTAMP;
--    V_DATE INTERVAL DAY(4) TO SECOND(3) := '2 02:05:21.012';
    -- ey, dias con 9999 digitos, luego segunos con precision de 3 fracciones
    -- se puede usar para calcular fechas arriba o abajo
--    V_DATE INTERVAL YEAR TO MONTH:= '12-2';
    V_BOOL BOOLEAN := TRUE;
BEGIN 
    
    -- mostrar booleans es error
    dbms_output.put_line(V_BOOL);

END;