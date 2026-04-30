--1. Mostra el nom i cognom de tots els empleats. S'han de mostrar amb la primera lletra en
--majúscula i la resta en minúscules.
SELECT initcap(first_name), initcap(last_name) from employees;

--2. Mostra els empleats que han sigut contractats durant el més de maig.
SELECT * FROM employees
where TO_CHAR(hire_date,'MM') = '05';

--3. Mostra els oficis (job_title) diferents que hi ha a la base de dades.
SELECT distinct job_id as "Oficis"
from employees;

--4. Calcula quants empleats hi ha en cada departament.
SELECT department_id, COUNT(*) AS "Total Empleats"
FROM Employees
GROUP BY department_id
ORDER BY department_id;

--5. Calcula quants empleats hi ha de cada tipus d'ocupació (JOB_ID).
SELECT job_id, COUNT(*) as "Empleats en ocupacio"
FROM employees
GROUP BY job_id
order by job_id;

--6. Mostra el número de països que tenen cadascun dels continents que tinguin com
--identificador de regió 1,2 o 3-
SELECT region_id, count(*) As "Total Paises"
FROM countries
WHERE region_id In('1','2','3')
GROUP BY region_id;

--7. Mostra per cada manager el manager_id, el nombre d'emplets que té al seu carrec i la mitja
--dels salaris d'aquests empleats.
SELECT manager_id,
   count(employee_id) as "Employee_num",
   avg(salary) as "Salari Mitjana"
from employees
where manager_id is not null
group by manager_id;

--8. Mostra l’id del departament i el número d’empleats dels departaments amb més de 4
--empleats.
SELECT department_id, count(employee_id) as "Employee_num"
from employees
group by department_id
having count(employee_id) > 4;