--set SERVEROUTPUT on;

declare 
    v_number NUMBER(30) := 10;
    v_text VARCHAR2(50);
    v_name VARCHAR2(50) := 'Carodl';
BEGIN
    

    
    IF v_number <10 and v_name = 'Adam' THEN
        v_text := 'I am smaller than 10';
    ELSIF v_number < 20 THEN
        v_text := 'I am greater than 10 and smaller than 20';
    ELSE
        v_text := 'I am greater than than 20';
        IF v_number is null then
             v_text := 'the number is null or distint of carol';
        END IF;
    END IF;
    
    dbms_output.put_line(v_text);

end;