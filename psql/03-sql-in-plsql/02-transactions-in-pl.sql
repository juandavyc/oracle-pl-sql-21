--create table employees_copy as select * from EMPLOYEES fetch first 5 rows only;

--drop table employees_copy;


select * from EMPLOYEES_COPY ORDER BY EMPLOYEE_ID DESC FETCH FIRST 5 ROWS ONLY;

declare
    v_salary EMPLOYEES_COPY.salary%type := 100;

begin

    for i in 208..216 loop
    
--        insert into employees_copy
--            (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL,  HIRE_DATE, JOB_ID, SALARY)
--        values
--            (i, 'employee_id#'||i,'temp', 'abc@gmail.com', sysdate, 'IT_PROG',10000);


--        UPDATE EMPLOYEES_COPY set salary = v_salary
--        where employee_id = i;

        delete from EMPLOYEES_COPY where employee_id = i;

    end loop;    

end;
