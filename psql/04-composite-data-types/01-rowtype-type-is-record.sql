--set SERVEROUTPUT on;

declare 
--    r_emp employees%rowtype;
    type t_emp is record (
        first_name varchar2(50),
        last_name employees.last_name%type,
        salary employees.salary%type,        
        hire_date date
    );
    R_EMP T_EMP; -- instancia de la variable 
begin
    

--    select * into r_emp from employees where employee_id = '101';

    select first_name, last_name, salary, hire_date into r_emp
    from employees where employee_id = '101';

--    r_emp.first_name := 'juano';
--    r_emp.salary := 3000;
--    r_emp.hire_date := '1-JAN-20';
--    
    dbms_output.put_line(r_emp.first_name || ' ' || r_emp.salary|| ' '||  r_emp.hire_date);

end;


--/ 
-- select * from employees 
-- fetch first 5 rows only;