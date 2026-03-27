declare 
    cursor c_emps is select * from employees_copy where employee_id in (101,102,104);
    v_emps c_emps%rowtype;
begin

    for r_emps in c_emps loop
    
        update employees_copy 
            set phone_number = 3
            where employee_id = r_emps.employee_id;
    
    end loop;

end;

/ 

select * from employees_copy where employee_id in (101,102,104)