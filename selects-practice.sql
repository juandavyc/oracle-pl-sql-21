--SELECT emp.first_name || ' '|| emp.last_name AS FULLNAME,  emp.commission_pct
--FROM EMPLOYEES emp
--WHERE emp.commission_pct IS NULL

--SELECT emp.first_name, emp.department_id
--FROM EMPLOYEES emp
--WHERE emp.department_id IN (60,90)

--SELECT employee_id, emp.first_name, emp.department_id, emp.salary
--FROM EMPLOYEES emp
--ORDER BY emp.salary ASC
--FETCH FIRST 5 ROWS ONLY;
--
--
--SELECT employee_id, emp.first_name, emp.department_id, emp.salary
--FROM EMPLOYEES emp 
--ORDER BY SALARY DESC
--OFFSET 20 ROWS FETCH NEXT 5 ROWS ONLY
--
--SELECT emp.first_name, dep.department_name,TO_CHAR(emp.salary, 'L99G999D99')
--FROM employees emp
--INNER JOIN  departments dep ON emp.department_id = dep.department_id
--WHERE emp.salary > 10000
--ORDER BY emp.salary DESC
--OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY

select * from job_history jbh
WHERE 
 start_date >= DATE '2017-01-01' AND start_date <= DATE '2017-12-31'
-- start_date >= '01-JAN-17' AND start_date <= '31-DEC-17'
--jbh.start_date = TO_DATE('28-10-2011', 'DD-MM-YYYY')
-- TO_DATE('28-10-2011', 'DD-MM-YYYY')
--'28-OCT-11'
--DATE '2011-10-28'
FETCH FIRST 5 ROWS ONLY;

--select * from job_history jbh
--WHERE 
---- EXTRACT(YEAR FROM jbh.start_date) = 2017 -- muy lento, anula indices
----TRUNC(jbh.start_date) BETWEEN DATE '2017-01-01' AND DATE '2018-01-01'
--FETCH FIRST 5 ROWS ONLY


--SELECT 
--    department_id, 
--    COUNT(*) AS total_empleados,
--    TO_CHAR(SUM(salary), 'L99G999D99') AS nomina_total,
--    ROUND(AVG(salary), 2) AS promedio_salarial
--FROM employees
--GROUP BY department_id
--HAVING COUNT(*) > 5  -- Solo departamentos con más de 5 personas
--ORDER BY nomina_total DESC;
