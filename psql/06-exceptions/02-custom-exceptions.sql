--set SERVEROUTPUT on;
declare
    too_high_salary exception;
    v_salary_check number;
begin


    select salary into v_salary_check from employees where employee_id = 100;
    if v_salary_check > 20000 then
        raise too_high_salary;
--        raise_application_error(-20243, 'The salary of the selected employee is soo high!!');
    end if;
    
    -- we do our business if the salary is under 20000
    
    dbms_output.put_line('The salary is in an acceptable range');
    exception 
        when too_high_salary then
            dbms_output.put_line('this salary is too high');
            --rastro de migajas (true)
            raise_application_error(-20243, 'The salary of the selected employee is soo high!!', true);
--            raise_application_error(-20243, 'The salary of the selected employee is soo high!!');
    
end;
/
-- select salary  from employees where employee_id = 100
    
    