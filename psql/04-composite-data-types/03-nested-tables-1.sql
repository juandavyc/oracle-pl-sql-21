--set SERVEROUTPUT on;

declare
    type e_list is table of employees.first_name%type;
    emps e_list := e_list();
    idx pls_integer := 1;
--    i number := 0;
begin

    for x in 100..110 loop
    
        emps.extend;   
        
        select first_name 
        into emps(idx) -- guarda push
        from employees 
        where employee_id = x;
        
        idx := idx+1;
        
        
    end loop;
    
    
    emps.delete(3);
    
    
--  manual
--    emps := e_list('lex','linda','leela');
--    
--    emps.extend;
--    emps(4) := 'bobo';
--    
    for i in 1..emps.count() loop
        if emps.exists(i) then
            dbms_output.put_line(emps(i));
        else 
            dbms_output.put_line('--deleted--');    
        end if;
    end loop;

--    i := emps.first;
--    
--    while i is not null loop
--        dbms_output.put_line(emps(i));    
--        i := emps.next(i);
--    end loop;
    

end;