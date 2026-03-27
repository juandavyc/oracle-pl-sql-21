declare
--    cursor c_emps is select * from employees where department_id = 30;
    --v_emps c_emps%rowtype;
begin


    for i in (select * from employees where department_id = 30) loop
    
        dbms_output.put_line(i.EMPLOYEE_ID || ' ' ||i.FIRST_NAME);
    
    end loop;

--    open c_emps;   
--    
--    loop 
--    
--        fetch c_emps into v_emps;
--        exit when c_emps%notfound;
--        
--        dbms_output.put_line(v_emps.EMPLOYEE_ID || ' ' ||v_emps.FIRST_NAME);
--    
--    end loop;
--    
--        close c_emps;

end;
    