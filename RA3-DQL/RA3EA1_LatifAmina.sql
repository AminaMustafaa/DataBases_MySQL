-- 1. Crea una consulta per mostrar el cognom i el salari dels empleats que guanyen més de 12.000.
Select last_name, Salary
from Employees
where salary > 12000;

-- 2. Crea una consulta per a mostrar el cognom de l’empleat i el número de departament d’empleat amb id 176.
Select last_name, department_id
from Employees
where Employee_id = 176;

-- 3. Crea una consulta per a mostrar el cognom i el número de departament 
-- de tots els empleats que els seus salari no estiguin dins del rang 5000 i 12000.
Select last_name, department_id
from Employees
where salary  not between 5000 and 12000;
-------------------- Or -----------------------
SELECT last_name, department_id
From Employees
where salary < 5000 OR salary > 12000;

-- 4. Crea una consulta per mostrar el cognom de l’empleat, l’identificador del càrrec 
-- (JOB:ID) i la data de contractació dels empleats contractats entre el 20 de febrer de 1998
-- i l'1 de maig de 1998. Ordenar la consulta en ordre ascendent per data de contractació.
Select last_name, job_id, hire_date
from Employees
where hire_date  between '1998-02-20' and '1998-05-01' 
order by hire_date asc;

-- 5. Crea una consulta per mostrar el cognom i el número de departament de tots els empleats
-- dels departaments 20 i 50, ordena per ordre alfabètic per cognom.
Select last_name, department_id
from Employees
where department_id IN (20,50)
order by last_name asc;

-- 6. Crea una consulta per mostrar el cognom i la data de contractació de tots els empleats
-- contractats l'any 1998.
Select last_name, hire_date
from Employees
where hire_date  between '1998-01-01' and '1998-12-31';

-- 7. Crea una consulta per mostrar el cognom i el càrrec (JOB_ID) de tots els empleats que no
-- tenen director assignat.
SELECT last_name, job_id
FROM Employees
WHERE manager_id is null;

-- 8. Crea una consulta per a mostrar el cognom, el salari i la comissió de tots els empleats que
-- tenen comissions. Ordenar les dades en ordre descendent de salaris i comissions.
SELECT last_name, Salary, commission_pct
FROM Employees
WHERE commission_pct is not null
ORDER BY salary desc, commission_pct desc;

-- 9. Crea una consulta per mostrar el cognom de tots els empleats que tingui una a como tercera
-- lletra (en aquest camp cognom).
SELECT last_name
FROM Employees
WHERE last_name like '---a%'

-- 10. Crea una consulta per mostrar el cognom de tots els empleats que tinguin una a i una e
-- (en aquest camp cognom).
SELECT last_name
FROM Employees
WHERE last_name like '%a%' 
and last_name like '%e%';

--11. Crea una consulta per a mostrar el cognom, el càrrec (JOB_ID) i el salari de tots els
-- empleats on els càrrecs siguin representants de vendes (AC_ACCOUNT) o encarregats de
-- stock (AD_ASST) i els salaris no siguin iguals a 2500, 3500 ni 7000.
SELECT last_name, job_id, salary
FROM Employees
WHERE job_id in('ac_account', 'ad_asst')
and salary not in (2500, 3500, 7000);