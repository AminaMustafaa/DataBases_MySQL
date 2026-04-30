-- 1. Mostra el nom de l’empleat, el nom del departament on treballa i l'id del seu cap. Fes servir
-- primer JOIN i USING i després o resols amb JOIN ON.
-- with JOIN and USING
Select e.first_name, d.department_name, e.manager_id
from employees e
join departments d using (department_id);

-- with JOIN ON
Select e.first_name, d.department_name, e.manager_id
from employees e
join departments d on e.department_id = d.department_id;

-- 2. Mostra la ciutat i el nom del departament de la localització 1400 (LOCATION_ID=1400).
-- Primer ho resols fent servir JOIN ON i després fent servir JOIN USING.
Select l.city, d.department_name
from locations l
join departments d on l.location_id = d.location_id 
where l.location_id = '1400';

Select l.city, d.department_name
from locations l
join departments d using (department_id)
where l.location_id = '1400';

-- 3. Mostra el cognom i la data de contractació de qualsevol empleat contractat després de
-- l’empleat Davies. Fes servir JOIN.
select e.last_name, e.hire_date
from employees e
join employees davies on davies.last_name = 'Davies'
where e.hire_date > davies.hire_date;

-- 4. Mostra el nom i cognom dels empleats, el nom del departament on treballen i el nom de la
-- ciutat on es troba el departament. Fes servir primer JOIN i USING i després o resols amb JOIN ON.
Select e.first_name,e.last_name, d.department_name, l.city
from employees e
join departments d on e.department_id = d.department_id
join locations l on l.location_id = d.location_id;

Select e.first_name,e.last_name, d.department_name, l.city
from employees e
join departments d using(department_id)
join locations l using (location_id);

-- 5. Per cada empleat mostra l’id del departament on treballa, el cognom de l’empleat i el
-- cognom de l’empleat company que treballa al mateix departament que ell. Assignar a cada
-- columna una etiqueta adequada. Els camps a mostrar són; department_id com "Num
-- departament", last_name com "Empleat" i last_name com "Company". Fes servir JOIN.
Select e.department_id as "Num departament",
    e.last_name as "Empleats", c.last_name as "Company"
from employees e
join employees c using(department_id)
where e.last_name != c.last_name;