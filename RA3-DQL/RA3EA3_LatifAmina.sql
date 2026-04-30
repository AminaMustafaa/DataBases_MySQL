-- 1. Mostra el nom del departament, el nom i el cognom dels empleats que el seu departament
--sigui Sales.
SELECT d.department_name, e.first_name, e.last_name
from departments d, employees e
where d.department_id = e.department_id 
and d.department_name like 'Sales';

-- 2. Mostra el nom del departament i totes les dades dels empleats que no treballen en el
--departament 'IT' ni 'Purchasing'.
SELECT d.department_name, e.*
from departments d, employees e
where d.department_id = e.department_id 
and --d.department_name  not like 'IT' and d.department_name  not like 'Purchasing';
d.department_name not in('IT','Purchasing');

-- 3. Mostra els noms de les ciutats que els noms dels departaments tinguin una u en la segona
--posició.
SELECT l.city
from locations l, departments d
where d.location_id = l.location_id 
and d.department_id like '_u%';

-- 4. Mostra la ciutat i totes les dades dels departaments que es troben al codi postal '98199'.
SELECT l.city, d.*
from locations l, departments d
where l.location_id = d.location_id 
and l.postal_code = '98199';

-- 5. Mostra el job_title i totes les dades dels empleats que el seu job_title sigui Programmer.
SELECT j.job_title, e.*
from jobs j,employees e
where j.job_id = e.job_id 
and j.job_title like 'Prog%';

-- 6. Mostra els noms dels països (country_name) i el nom del continent (region_name) d'Àsia i
-- Europa.
SELECT c.country_name, r.region_name
FROM countries c,regions r
where r.region_id = c.region_id 
and lower(r.region_name) like 'asia' OR lower(r.region_name) like 'europe';

-- 7. Mostra els departaments que tinguin empleats que hagin finalitzat el seu contracte a l'any
-- 1993.
SELECT d.department_name
from departments d, employees e
WHERE d.department_id = e.department_id 
and extract(year from e.hire_date) = '1993';

-- 8. Mostra el nom, el cognom i el nom del departament dels empleats que treballen a Seattle.
SELECT d.department_name,e.first_name, e.last_name
from departments d,employees e, locations l
where d.department_id = e.department_id
and d.location_id = l.location_id
and lower(l.city) like 'seattle';

-- 9. Mostra els noms de tots els departaments i la ciutat i país on estiguin ubicats.
SELECT d.department_name,l.city,c.country_name
from departments d, locations l, countries c
where d.location_id = l.location_id
and c.country_id = l.country_id;

-- 10. Mostra el cognom i el job_id dels empleats que tinguin el mateix ofici que el seu cap i
-- mostra el nom del cap.
SELECT e.last_name AS "Employee", e.job_id,m.first_name AS "Manager Name"
from employees e, employees m
where e.manager_id = m.employee_id
and e.job_id = m.job_id;

-- 11. Mostra el cognom dels empleats que tinguin el mateix ofici que el seu cap, el nom del cap
-- i mostra també el nom de l'ofici (job_title).
SELECT e.last_name AS "Employee", m.first_name AS "Manager Name", j.job_id AS "Job Title"
from employees e, employees m, jobs j
where e.manager_id = m.employee_id
and e.job_id = m.job_id
and e.job_id = j.job_id;









