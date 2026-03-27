declare
    type t_edu is record(
        primary_school varchar2(100),
        high_school varchar2(100),        
        university varchar2(100),
        uni_gratuate_date date   
    ); 
    
    type t_emp is record(
        first_name varchar(100),--
        last_name employees.last_name%type,--
        salary employees.salary%type not null default 1000,--
        hire_date date,--
        DEPARTMENT_ID employees.DEPARTMENT_ID%type,--
        department departments%rowtype,
        education t_edu
    );
    r_emp t_emp;
begin
    
    select first_name, last_name, salary, hire_date, DEPARTMENT_ID
    into r_emp.first_name,r_emp.last_name,r_emp.salary,r_emp.hire_date,r_emp.DEPARTMENT_ID
    from employees     
    where employee_id = '101';
    
    select * into r_emp.department from departments where DEPARTMENT_ID = r_emp.DEPARTMENT_ID;
    
    
    r_emp.education.primary_school := 'ps';
    r_emp.education.high_school := 'hs';
    r_emp.education.university := 'u';
    r_emp.education.uni_gratuate_date := '1-JAN-2016';
        
    
    dbms_output.put_line(r_emp.department.DEPARTMENT_NAME);
    
    dbms_output.put_line(r_emp.first_name || ' ' || r_emp.last_name);
                
    dbms_output.put_line(r_emp.education.primary_school || ' ' || r_emp.education.uni_gratuate_date);
    
    
end;