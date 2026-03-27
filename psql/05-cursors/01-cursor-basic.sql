--set SERVEROUTPUT on;
declare
    cursor c_emps is 
        select emp.first_name, emp.last_name, dep.department_name from employees emp
        inner join departments dep ON emp.department_id = dep.department_id 
        where dep.department_id between 30 and 60;
    v_first_name employees.first_name%type;
    v_last_name employees.last_name%type;
    v_department_name departments.department_name%type;
begin

    open c_emps;    
    
    fetch c_emps into v_first_name, v_last_name, v_department_name;
    
    dbms_output.put_line(v_first_name|| ' ' ||v_last_name || ' -> '|| v_department_name );
    
    close c_emps;


end;
