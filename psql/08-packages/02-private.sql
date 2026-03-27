--set SERVEROUTPUT on;

begin
-- this not work
--    dbms_output.put_line(emp.v_sal_inc);
--     dbms_output.put_line(emp.print_test);
     dbms_output.put_line(emp.get_avg_salary(50));


end;