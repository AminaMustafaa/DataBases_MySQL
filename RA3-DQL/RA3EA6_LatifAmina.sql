-- 1. Mostra el nom del venedor i el codi del client de totes les comandes que ha venut.
SELECT rv.nombre, p.clie
FROM repventas rv
    JOIN pedidos p ON rv.num_empl=p.rep;

-- 2. Mostra el nom del venedor i el codi del client de totes les comandes que ha venut. Si hi ha
-- algun venedor que no hagi fet comandes també mostrarem el seu nom. Qui és aquest venedor
-- que no ha gestionat cap comanda.
SELECT rv.nombre, p.clie
FROM repventas rv
    LEFT JOIN pedidos p ON rv.num_empl=p.rep
 WHERE p.clie IS NOT NULL;

-- 3. Mostra el nom del venedor i el nom del client de totes les comandes que ha venut. Si hi ha
-- algun venedor que no hagi fet comandes també mostrarem el seu nom.
SELECT rv.nombre,c.empresa
FROM repventas rv
    LEFT JOIN pedidos p ON rv.num_empl=p.rep
    LEFT JOIN clientes c ON p.clie=c.num_clie;

-- 4. Mostra les següents dades de les comandes que ha venut de cada venedor:
-- nom_venedor, quantitat_comandes, import_total, import_minim, import_maxim,importe_promig.
SELECT rv.nombre, count(p.clie) AS quantitat_comandes, sum(p.importe) AS import_total,
       min(p.importe) AS import_minim, max(p.importe) import_maxim,avg(p.importe) AS importe_promig
FROM repventas rv
    LEFT JOIN pedidos p ON rv.num_empl=p.rep
GROUP BY rv.nombre;

-- 5. Mostra el nom de l'empresa client, l'identificador i el nom del venedor, i el numero
--d'oficina i la ciutat en la que treballa el venedor en cas de tenir una oficina assignada.
SELECT c.empresa, rv.num_empl, rv.nombre, rv.oficina_rep, o.ciudad
FROM clientes c
    JOIN repventas rv ON rv.num_empl=c.rep_clie
    LEFT JOIN oficinas o ON rv.oficina_rep=o.oficina;


