DECLARE
    v_outer VARCHAR2(50) := 'Outer!';
BEGIN

    DECLARE
    v_inner VARCHAR2(39) := 'Inner var';
    BEGIN
        dbms_output.put_line('Inside -> ' || v_outer);
        dbms_output.put_line('Inside_inner -> ' || v_inner);

    END;
    dbms_output.put_line(v_outer);
    
END;