declare
-- manual records
--    type r_emps is record(
--        first_name employees.first_name%type,
--        last_name employees.last_name%type,
--        department_name departments.department_name%type
--    );
--    v_emps r_emps;    
-- rowtypes
--    cursor c_emps is 
--        select emp.first_name, emp.last_name, dep.department_name from employees emp
--        inner join departments dep ON emp.department_id = dep.department_id 
--        where dep.department_id between 30 and 60;   
    cursor c_emps is select first_name, last_name from employees;   
    v_emps employees%rowtype;
begin

    open c_emps;    
    
    fetch c_emps into v_emps.first_name, v_emps.last_name;
    
--    dbms_output.put_line(v_emps.first_name|| ' ' ||v_emps.last_name || ' -> '|| v_emps.department_name );
    
    dbms_output.put_line(v_emps.first_name|| ' ' ||v_emps.last_name);
    
    close c_emps;


end;
