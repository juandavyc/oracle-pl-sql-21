declare 
    cursor c_emps is 
    -- rowid para busquedas mas efectivas
        select e.rowid, e.salary from employees e 
        join departments d on e.DEPARTMENT_ID = d.DEPARTMENT_ID
        where e.department_id = 30
        for update wait 5;
--    c_emps
begin
    
    for r_emps in c_emps loop
    
        update employees 
        set salary = salary+6
--        where employee_id = r_emps.employee_id;
--        where current of c_emps; -- forma simple
        where rowid = r_emps.rowid; -- cuanto tiene join
    
    end loop;

end;
/
    select e.salary from employees e 
    join departments d on e.DEPARTMENT_ID = d.DEPARTMENT_ID
    where e.department_id = 30