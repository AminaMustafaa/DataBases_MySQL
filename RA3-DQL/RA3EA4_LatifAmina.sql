-- 1. Calcular el nombre empleats que realitzen cada ofici a cada departament.
-- Les dades que es visualitzen són: codi del departament, ofici i nombre empleats.
SELECT department_id, job_id As ofici,count(*) As nombre_empleats
FROM employees
GROUP BY department_id,job_id;

-- 2. Mostra el nom del departament i el número d'emplets que té cada departament.
SELECT d.department_name, count(*) As numero_empleats
FROM departments d, employees e
WHERE d.department_id = e.department_id
GROUP BY d.department_name;

-- 3. Mostra el número d'empletas del departamant de 'SALES'.
SELECT d.department_name, count(*) As numero_empleats
FROM departments d, employees e
WHERE d.department_id = e.department_id and d.department_name like('Sales')
group by d.department_name;

--4. Mostra quants departaments diferents hi ha a Seattle.
SELECT count(d.department_id) as total_departaments
FROM departments d, locations l
WHERE d.location_id = l.location_id and l.city  like ('Seattle');

--5. Mostra per cada cap (manager_id), la suma dels salaris dels seus empleats, però només, per
-- aquells casos en els quals la mitja del salari dels seus empleats sigui més gran que 5000.
SELECT manager_id , sum(salary) as total_salary
FROM employees
WHERE manager_id is not null
group by manager_id
having   avg(salary) > '5000';

-- 6. Mostra per cada cap (manager_id) quants empleats tenen al seu carrec i quin és el salari
-- màxim, però només per aquells caps amb més de 6 empleats al seu càrrec.
SELECT manager_id , count(*) as total_empleats, max(salary) as max_salary
FROM employees
WHERE manager_id is not null
group by manager_id
having count(*)  > '6';

-- 7. Fes al mateix que a la consulta anterior, però només per aquells caps que tinguin com a
-- id_manager_id 100, 121 o 122. Ordena els resultats per manager_id.
SELECT manager_id , count(*) as total_empleats, max(salary) as max_salary
FROM employees
WHERE manager_id in('100','121','122')
group by manager_id
order by manager_id;






