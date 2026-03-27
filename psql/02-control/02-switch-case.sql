declare
    v_job_code varchar2(10) := 'IT_PROG';
    v_department varchar(10) := 'IT';
    v_salary_increase number;
begin
    
--    v_salary_increase := case v_job_code
--        when 'SA_MAN'then .2
--        when 'IT_MAN'then .3
--        else 0
--        end;
    v_salary_increase := case 
        when v_job_code = 'SA_MAN'then .2 -- puedo meter logica aca
        when v_department = 'IT' and v_job_code in('IT_MAN', 'IT_PROG') then .3
        else 0
        end;
    dbms_output.put_line('new salary: ' || v_salary_increase);
end;
