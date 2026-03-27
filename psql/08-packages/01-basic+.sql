create or replace PACKAGE BODY EMP AS

 -- private procedure
 
  v_sal_inc int := 500;
 
  procedure print_test is
  begin
    dbms_output.put_line('Test: '||v_sal_inc);
  end;


  procedure increase_salaries AS
  BEGIN
    
    for r1 in cur_emps LOOP
    
        update EMPLOYEES_COPY set salary = salary + v_salary_increse_rate;
        
    end loop;
    
    NULL;
  END increase_salaries;

  function get_avg_salary(p_deparment_id int) return number AS
    v_avg_salary number := 0;
  BEGIN
        select avg(salary) into v_avg_salary
        from EMPLOYEES_COPY
        where department_id = p_deparment_id ;
    -- TODO: Implementation required for function EMP.get_avg_salary
    RETURN v_avg_salary;
  END get_avg_salary;

END EMP;