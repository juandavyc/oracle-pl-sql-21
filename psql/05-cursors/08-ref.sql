declare
-- rowtype
--    type t_emps is ref cursor return employees%rowtype;    
--    rc_emps t_emps;
--    r_emps rc_emps%rowtype;
-- type
    r_emps employees%rowtype;
    type t_emps is ref cursor return  r_emps%type;
    rc_emps t_emps;
begin

    open rc_emps for select * from employees;

    loop 
        fetch rc_emps into r_emps;
        exit when rc_emps%notfound;
        
        dbms_output.put_line(r_emps.first_name||' : '|| r_emps.last_name);
    end loop;
        close rc_emps;
end;