SET SERVEROUTPUT ON;

desc employees;

declare 

    v_type employees.job_id%type;
    v_type2 v_type%type;
    v_type3 employees.job_id%type;

begin

    v_type := 'ADMIN';
    v_type2 := 'AN_TY';
    v_type3 := NULL;
--        v_type := 'IT_PROG';

    
    dbms_output.put_line(v_type);
    dbms_output.put_line(v_type2);
    dbms_output.put_line(v_type3 || ' Hello');
end;

--select * from jobs