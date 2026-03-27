--set SERVEROUTPUT on;
declare
    v_name varchar2(50);
    v_department_name varchar2(50);
begin
    
    select first_name into v_name from employees where employee_id = 100;
    begin    
        select department_id into v_department_name from employees where first_name = v_name;
        
        exception
            when too_many_rows then
            v_department_name := 'Error in department name';
            
    end;
    dbms_output.put_line('hello, '|| ' - '||v_name || 'your-deparment is:  '||v_department_name);

exception 
    when no_data_found then
        dbms_output.put_line('there is no employee with the selected id');
    when too_many_rows then
        dbms_output.put_line('there are mote than one employee with the name: '||v_name);
        
    when others then
         dbms_output.put_line('An unexpected error happend.');
         dbms_output.put_line(sqlcode||' -> '||sqlerrm);
end;