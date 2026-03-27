--set SERVEROUTPUT on;
set autoprint on;
VARIABLE var_text VARCHAR2(30);
VARIABLE var_number NUMBER;

declare
    v_text varchar2(30);
BEGIN
    :var_text := 'pl/sql';
    v_text := :var_text;
    
    :var_number := 20;
    
--    dbms_output.put_line('Hi, ' || v_text);
    

end;
/
print var_text;