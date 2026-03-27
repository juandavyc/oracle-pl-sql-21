create procedure increase_salaries AS
    
    cursor c_emps is select * from employees_copy for update;
    v_salary_increate pls_integer :=1.10;
    v_old_salary pls_integer;
begin
    
    
    for r_emp in c_emps loop
        
        v_old_salary := r_emp.salary;
        
        r_emp.salary := r_emp.salary*v_salary_increate +  r_emp.salary * nvl(r_emp.commission_pct, 0);
        -- acualizar por indice de memoria
        update employees_copy set row = r_emp where current of c_emps;
            dbms_output.put_line('Salary of '||r_emp.employee_id || ', $'|| r_emp.salary);
        
    end loop;
     
    
end;

