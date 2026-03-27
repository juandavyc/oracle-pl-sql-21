declare
    cursor c_emps(p_dept_id number) is -- muchos
        select first_name,last_name,department_name
        from employees join departments using (department_id)
        where department_id = p_dept_id;    
    v_emps c_emps%rowtype;
begin

    open c_emps(:b_dept_id);
        
    fetch c_emps into v_emps;
    
    dbms_output.put_line(v_emps.first_name|| ' ' ||v_emps.last_name);
     
    close c_emps;
    
    -- re-open-cursor
    
    dbms_output.put_line('-- re open--');
    
    open c_emps(:b_dept_id);
    
    loop 
    
        fetch c_emps into v_emps;
        exit when c_emps%notfound;
    
    dbms_output.put_line(v_emps.first_name|| ' ' ||v_emps.last_name);
    
    end loop;
        close c_emps;

    
    dbms_output.put_line('-- re open-modern--');
    
    for i in c_emps(:b_dept_id) loop
    
        dbms_output.put_line(i.first_name|| ' ' ||i.last_name);

    end loop;
    
    

end;