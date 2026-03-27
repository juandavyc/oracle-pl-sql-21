--create table employees_copy as select * from EMPLOYEES fetch first 5 rows only;
--set SERVEROUTPUT on;
--drop table employees_copy;

create sequence employee_id_seq 
start with 207
increment by 1;


declare
   v_seq_num NUMBER;

begin


    select employee_id_seq.nextval into v_seq_num from dual;

    dbms_output.put_line(v_seq_num);


end;
