declare

    
    type r_employee is record (
        email employees.email%type,
        first_name employees.first_name%type,
        salary employees.salary%type
    );
    
    type e_list is table of r_employee index by pls_integer;

    v_emp_list e_list;
    v_emp_record r_employee;

    idx employees.employee_id%type;  
--    v_first_name employees.first_name%type;
--    v_email employees.email%type;    
--    v_salary employees.salary%type;
    
begin 

    
    for x in 100..104 loop
    
        select first_name, email, salary
        into v_emp_record.first_name,v_emp_record.email,v_emp_record.salary
        from employees
        where employee_id = x;
        
        v_emp_list(x) := v_emp_record;
    
    end loop;
    
    idx := v_emp_list.first;
    
    while idx is not null loop
        -- Accedemos a los campos específicos para imprimir
        dbms_output.put_line('ID: ' || idx || 
                             ' | Nombre: ' || v_emp_list(idx).first_name || 
                             ' | Email: ' || v_emp_list(idx).email);
                             
        idx := v_emp_list.next(idx);
    end loop;


end;