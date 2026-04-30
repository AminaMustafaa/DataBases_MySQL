//------- Exercicis 10 ---------
/* 1. Mostra els noms dels venedors i les seves quotes dels venedors amb quotes que siguin
iguals o superiors a l'objectiu de la seva oficina de vendes. Fes-ho primer amb una
subconsulta i després amb un JOIN.
El resultat mostra 2 files */
SELECT  rv.nombre,rv.cuota
FROM repventas rv
JOIN oficinas o
ON rv.oficina_rep = o.oficina
WHERE rv.cuota >= (
    SELECT objetivo
    FROM oficinas
    WHERE oficina = rv.oficina_rep
);

/* 2. Mostra l'identificador de l'oficina i la ciutat de les oficines on l'objectiu de vendes de
l'oficina excedeix la suma de quotes dels venedors d'aquella oficina. (Utilitza la subconsulta).
El resultat mostra 2 files */
SELECT o.oficina,o.ciudad
FROM oficinas o
WHERE o.objetivo > (
    SELECT SUM(rv.cuota)
    FROM repventas rv
    WHERE rv.oficina_rep = o.oficina
);

/* 3. Mostra el nom i l'edat de tots els venedors que no dirigeixen una oficina. Utilitza el test
d'existència.
El resultat mostra 6 files */
SELECT  rv.nombre,rv.edad
FROM repventas rv
WHERE NOT EXISTS (
    SELECT o.dir
    FROM oficinas o
    WHERE o.dir=rv.num_empl
);

/* 4. Mostra l'identificador del fabricant com a "Fabricant", l'identificador del producte com a
"codi Producte", la descripció i les existèncie dels productes del fabricant amb identificador
"aci" que les existències superen les existències del producte amb identificador de producte
"41004". (Utilitza la subconsulta).
El resultat mostra 3 files */
SELECT p.id_fab AS "Fabricant" ,p.id_producto AS "Codi Producte",
       p.descripcion,p.existencias
FROM productos p
WHERE p.id_fab = 'aci' AND  p.existencias > (
    SELECT px.existencias
    FROM productos px
    WHERE px.id_producto = '41004'
);

/* 5. Mostra Tots els clients, identificador i nom de l'empresa, que han estat atesos per (que han
fet comanda amb) Bill Adams. (Utilitza només subconsultes).
El resultat mostra 2 files. */
SELECT c.num_clie, c.empresa
FROM clientes c
WHERE c.num_clie IN (
    SELECT p.clie
    FROM pedidos p
    WHERE p.rep = (
        SELECT rv.num_empl
        FROM repventas rv
        WHERE rv.nombre = 'Bill Adams'
    )
);

/* 6. Mostra l’identificador d’empleat i el nom dels venedors que han acceptat una comanda que
representa més del 10% de la seva quota. Ordena els resultats per codi de venedor. Fes-ho
primer amb una subconsulta i després amb un consulta multitaula (sense el JOIN).
El resultat mostra 3 files */
SELECT rv.num_empl,rv.nombre
FROM repventas rv
WHERE rv.num_empl IN (
        SELECT p.rep
        FROM  pedidos p
        WHERE p.importe > (0.10 * rv.cuota)
     )
ORDER BY 1;

//------- Exercicis 11 ---------

/* Exercici 1 BBDD training
Mostrar l'identificador del client i el nom de l’empresa client dels clients on el límit de crèdit sigui més petit que
la suma de tots els imports de les comandes d'aquell client. Utilitza la subconsulta i no es pot agrupar.
El resultat mostra 3 files*/
SELECT c.num_clie,c.empresa
FROM clientes c
WHERE c.limite_credito < (
    SELECT sum(p.importe)
        FROM pedidos p
        WHERE c.num_clie=p.clie
);

/* Exercici 2 BBDD training
Mostrar tots els camps d'aquelles oficines que tots els seus venedors tinguin unes vendes superiors a la suma dels
imports de totes les comandes. Utilitza subconsultes.
El resultat mostra 4 files*/
SELECT *
FROM oficinas o
WHERE NOT EXISTS (
    SELECT 1
    FROM repventas rv
    WHERE rv.oficina_rep=o.oficina AND rv.ventas <= (
        SELECT sum(p.importe)
        FROM pedidos p
    )
);

/* Exercici 3 BBDD training
Mostra el nom de l'empresa client, l'identificador i el nom del venedor assignat al client, i l’identificador i la
ciutat de l'oficina en la que treballa el venedor assignat al client en cas que aquest tingui una oficina assignada.
El resultat mostra 21 files*/
SELECT c.empresa, rv.num_empl , rv.nombre, o.oficina, o.ciudad
FROM clientes c
JOIN repventas rv ON c.rep_clie = rv.num_empl
LEFT JOIN oficinas o ON Rv.oficina_rep = o.oficina;

/*Exercici 4 BBDD training
Revisa aquest exemple d’utilització de l’expressió condicional CASE, similar a IF/ELSE en altres llenguatges de
programació, en una consulta a la base de dades HR:
SELECT employee_id,
CASE
WHEN employee_id =100 THEN (SELECT last_name FROM employees WHERE employee_id =100)
WHEN employee_id =120 THEN (SELECT last_name FROM employees WHERE employee_id =120)
ELSE 'Other'
END
FROM employees;
Utilitza el CASE per mostrar el següent:
Si el client amb el nom 'Zetacorp' ha fet més de 10 comandes mostra el missatge 'Gran Client'.
Si ha fet entre 5 i 10 comandes mostra el missatge 'Client Mitjà'.
Si ha fet menys de 5 comades mostra el missatge 'Petit Client'.
S’ha de mostrar el número de comades que ha fet aquest client i el missatge corresponent.*/
SELECT count(*) AS "Total Comandes",
CASE
    WHEN count(*) > '10' THEN 'Gran Client'
    WHEN count(*) >= '5' THEN 'Mitjana Client'
ELSE 'Petit Client'
END
FROM pedidos p
JOIN clientes c ON p.clie=c.num_clie
WHERE c.empresa = 'Zetacorp';
