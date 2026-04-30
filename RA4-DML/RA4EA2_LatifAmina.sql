psql -U postgres
CREATE DATABASE agenda;
CREATE USER agenda WITH SUPERUSER CREATEROLE ENCRYPTED PASSWORD 'agenda';
ALTER DATABASE agenda OWNER TO agenda;
GRANT ALL PRIVILEGES ON DATABASE agenda TO agenda;
\q

psql -U agenda -W -d agenda

CREATE TABLE FITXA(
     DNI NUMERIC(10),
     NOM VARCHAR(30) NOT NULL,
    COGNOMS VARCHAR(70) NOT NULL,
    ADREÇA VARCHAR(60),
   TELEFON VARCHAR(11) NOT NULL,
   PROVINCIA VARCHAR(30),
   DATA_NAIX DATE DEFAULT CURRENT_DATE,
   CONSTRAINT PK_FITXA PRIMARY KEY(DNI)
);

ALTER TABLE FITXA
ADD COLUMN EQUIP INT;

SHOW datestyle;

SET DATESTYLE TO European;
SHOW datestyle;

ALTER TABLE fitxa
ALTER COLUMN telefon TYPE varchar(20);

INSERT INTO fitxa (dni, nom, cognoms, "adreÇa", telefon, equip, provincia, data_naix)
VALUES
(3421232, 'LUIS MIGUEL', 'ACEDO GÓMEZ', 'GUZMÁN EL BUENO, 90', '969-23-12-56', 1, NULL, '1970-05-05');

INSERT INTO fitxa (dni, nom, cognoms, "adreÇa", telefon, equip, provincia, data_naix)
VALUES
(4864868, 'BEATRIZ', 'SANCHO MANRIQUE', 'ZURRIAGA, 25', '93-232-12-12', 2, 'BCN', '1978-07-06');

ALTER TABLE fitxa
RENAME COLUMN "adreÇa" TO adreca;

agenda=# DELETE FROM fitxa WHERE dni = 3421232;
DELETE 1
agenda=# SELECT * FROM fitxa;
   dni   |   nom   |     cognoms     |    adreca    |   telefon    | provincia | data_naix  | equip
---------+---------+-----------------+--------------+--------------+-----------+------------+-------
 4864868 | BEATRIZ | SANCHO MANRIQUE | ZURRIAGA, 25 | 93-232-12-12 | BCN       | 1978-07-06 |     2
(1 row)


agenda=# INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia)
agenda-# VALUES
agenda-# (3421232, 'LUIS MIGUEL', 'ACEDO GÓMEZ', 'GUZMÁN EL BUENO, 90', '969-23-12-56', 1, NULL);
INSERT 0 1

TRUNCATE TABLE fitxa;

INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES
(3421232, 'LUIS MIGUEL', 'ACEDO GÓMEZ', 'GUZMÁN EL BUENO, 90', '969-23-12-56', 1, NULL, '1970-05-05'),
(4864868, 'BEATRIZ', 'SANCHO MANRIQUE', 'ZURRIAGA, 25', '93-232-12-12', 2, 'BCN', '1978-07-06');


BEGIN;

INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES
(7868544, 'JONÁS', 'ALMENDROS RODRÍGUEZ', 'FEDERICO PUERTAS, 3', '915478947', 3, 'MADRID', '1987-01-01'),
(8324216, 'PEDRO', 'MARTÍN HIGUERO', 'VIRGEN DEL CERRO, 154', '961522344', 5, 'SORIA', '1978-04-29');

ROLLBACK;

agenda=# SELECT * FROM fitxa;
   dni   |     nom     |     cognoms     |       adreca        |   telefon    | provincia | data_naix  | equip
---------+-------------+-----------------+---------------------+--------------+-----------+------------+-------
 3421232 | LUIS MIGUEL | ACEDO GÓMEZ     | GUZMÁN EL BUENO, 90 | 969-23-12-56 |           | 1970-05-05 |     1
 4864868 | BEATRIZ     | SANCHO MANRIQUE | ZURRIAGA, 25        | 93-232-12-12 | BCN       | 1978-07-06 |     2
(2 rows)

BEGIN; 
INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES
(14948992, 'SANDRA', 'MARTÍN GONZÁLEZ', 'PABLO NERUDA, 15', '916581515', 6, 'MADRID', '1970-05-05');
COMMIT;

agenda=# SELECT * FROM fitxa;
   dni    |     nom     |     cognoms     |       adreca        |   telefon    | provincia | data_naix  | equip
----------+-------------+-----------------+---------------------+--------------+-----------+------------+-------
  3421232 | LUIS MIGUEL | ACEDO GÓMEZ     | GUZMÁN EL BUENO, 90 | 969-23-12-56 |           | 1970-05-05 |     1
  4864868 | BEATRIZ     | SANCHO MANRIQUE | ZURRIAGA, 25        | 93-232-12-12 | BCN       | 1978-07-06 |     2
 14948992 | SANDRA      | MARTÍN GONZÁLEZ | PABLO NERUDA, 15    | 916581515    | MADRID    | 1970-05-05 |     6
(3 rows)

BEGIN;

INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES
(15756214, 'MIGUEL', 'CAMARGO ROMÁN', 'ARMADORES, 1', '949488588', 7, NULL, '1985-12-12');

SAVEPOINT intA;

COMMIT;

agenda=# SELECT * FROM fitxa;
   dni    |     nom     |     cognoms     |       adreca        |   telefon    | provincia | data_naix  | equip
----------+-------------+-----------------+---------------------+--------------+-----------+------------+-------
  3421232 | LUIS MIGUEL | ACEDO GÓMEZ     | GUZMÁN EL BUENO, 90 | 969-23-12-56 |           | 1970-05-05 |     1
  4864868 | BEATRIZ     | SANCHO MANRIQUE | ZURRIAGA, 25        | 93-232-12-12 | BCN       | 1978-07-06 |     2
 14948992 | SANDRA      | MARTÍN GONZÁLEZ | PABLO NERUDA, 15    | 916581515    | MADRID    | 1970-05-05 |     6
 15756214 | MIGUEL      | CAMARGO ROMÁN   | ARMADORES, 1        | 949488588    |           | 1985-12-12 |     7
(4 rows)


BEGIN;

INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES
(21158230, 'SERGIO', 'ALFARO IBIRICU', 'AVENIDA DEL EJERCITO, 76', '934895855', 8, 'BCN', '1987-11-11'),
(34225234, 'ALEJANDRO', 'ALCOCER JARABO', 'LEONOR DE CORTINAS, 7', '935321211', 9, 'MADRID', '1970-05-05');
SAVEPOINT intA;
COMMIT;

agenda=# SELECT * FROM fitxa;
   dni    |     nom     |     cognoms     |          adreca          |   telefon    | provincia | data_naix  | equip
----------+-------------+-----------------+--------------------------+--------------+-----------+------------+-------
  3421232 | LUIS MIGUEL | ACEDO GÓMEZ     | GUZMÁN EL BUENO, 90      | 969-23-12-56 |           | 1970-05-05 |     1
  4864868 | BEATRIZ     | SANCHO MANRIQUE | ZURRIAGA, 25             | 93-232-12-12 | BCN       | 1978-07-06 |     2
 14948992 | SANDRA      | MARTÍN GONZÁLEZ | PABLO NERUDA, 15         | 916581515    | MADRID    | 1970-05-05 |     6
 15756214 | MIGUEL      | CAMARGO ROMÁN   | ARMADORES, 1             | 949488588    |           | 1985-12-12 |     7
 21158230 | SERGIO      | ALFARO IBIRICU  | AVENIDA DEL EJERCITO, 76 | 934895855    | BCN       | 1987-11-11 |     8
 34225234 | ALEJANDRO   | ALCOCER JARABO  | LEONOR DE CORTINAS, 7    | 935321211    | MADRID    | 1970-05-05 |     9
(6 rows)

BEGIN;

INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES
(38624852, 'ALVARO', 'RAMÍREZ AUDIGE', 'FUENCARRAL, 33', '912451168', 10, 'MADRID', '1976-09-10');

SAVEPOINT intC;


agenda=*# SELECT * FROM fitxa;
   dni    |     nom     |     cognoms     |          adreca          |   telefon    | provincia | data_naix  | equip
----------+-------------+-----------------+--------------------------+--------------+-----------+------------+-------
  3421232 | LUIS MIGUEL | ACEDO GÓMEZ     | GUZMÁN EL BUENO, 90      | 969-23-12-56 |           | 1970-05-05 |     1
  4864868 | BEATRIZ     | SANCHO MANRIQUE | ZURRIAGA, 25             | 93-232-12-12 | BCN       | 1978-07-06 |     2
 14948992 | SANDRA      | MARTÍN GONZÁLEZ | PABLO NERUDA, 15         | 916581515    | MADRID    | 1970-05-05 |     6
 15756214 | MIGUEL      | CAMARGO ROMÁN   | ARMADORES, 1             | 949488588    |           | 1985-12-12 |     7
 21158230 | SERGIO      | ALFARO IBIRICU  | AVENIDA DEL EJERCITO, 76 | 934895855    | BCN       | 1987-11-11 |     8
 34225234 | ALEJANDRO   | ALCOCER JARABO  | LEONOR DE CORTINAS, 7    | 935321211    | MADRID    | 1970-05-05 |     9
 38624852 | ALVARO      | RAMÍREZ AUDIGE  | FUENCARRAL, 33           | 912451168    | MADRID    | 1976-09-10 |    10
(7 rows)

agenda=!# COMMIT;
ROLLBACK
agenda=# BEGIN;
BEGIN
agenda=*#
agenda=*# INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
agenda-*# VALUES
agenda-*# (45824852, 'ROCIO', 'PEREZ DEL OLMO', 'CERVANTES, 22', '912332138', 11, 'MADRID', '1987-12-06'),
agenda-*# (48488588, 'JESUS', 'BOBADILLA SANCHO', 'GAZTAMBIQUE, 32', '913141111', 13, 'MADRID', '1970-05-05');
INSERT 0 2
agenda=*#
agenda=*# SAVEPOINT intD;
SAVEPOINT
agenda=*#
agenda=*# DELETE FROM fitxa WHERE dni = 45824852;
DELETE 1
agenda=*#
agenda=*# SAVEPOINT intE;
SAVEPOINT
agenda=*#
agenda=*# SELECT * FROM fitxa;
   dni    |     nom     |     cognoms      |          adreca          |   telefon    | provincia | data_naix  | equip
----------+-------------+------------------+--------------------------+--------------+-----------+------------+-------
  3421232 | LUIS MIGUEL | ACEDO GÓMEZ      | GUZMÁN EL BUENO, 90      | 969-23-12-56 |           | 1970-05-05 |     1
  4864868 | BEATRIZ     | SANCHO MANRIQUE  | ZURRIAGA, 25             | 93-232-12-12 | BCN       | 1978-07-06 |     2
 14948992 | SANDRA      | MARTÍN GONZÁLEZ  | PABLO NERUDA, 15         | 916581515    | MADRID    | 1970-05-05 |     6
 15756214 | MIGUEL      | CAMARGO ROMÁN    | ARMADORES, 1             | 949488588    |           | 1985-12-12 |     7
 21158230 | SERGIO      | ALFARO IBIRICU   | AVENIDA DEL EJERCITO, 76 | 934895855    | BCN       | 1987-11-11 |     8
 34225234 | ALEJANDRO   | ALCOCER JARABO   | LEONOR DE CORTINAS, 7    | 935321211    | MADRID    | 1970-05-05 |     9
 48488588 | JESUS       | BOBADILLA SANCHO | GAZTAMBIQUE, 32          | 913141111    | MADRID    | 1970-05-05 |    13
(7 rows)



agenda=*# COMMIT;
COMMIT

BEGIN;

UPDATE fitxa
SET equip = 11
WHERE dni = 48488588;

SAVEPOINT intF;

agenda=*# SELECT * FROM fitxa WHERE dni = 48488588;
   dni    |  nom  |     cognoms      |     adreca      |  telefon  | provincia | data_naix  | equip
----------+-------+------------------+-----------------+-----------+-----------+------------+-------
 48488588 | JESUS | BOBADILLA SANCHO | GAZTAMBIQUE, 32 | 913141111 | MADRID    | 1970-05-05 |    11
(1 row)
ROLLBACK;

agenda=*# ROLLBACK TO SAVEPOINT intE;
ERROR:  no existe el «savepoint» «inte»


agenda=# ROLLBACK TO SAVEPOINT intD;
ERROR:  la orden ROLLBACK TO SAVEPOINT sólo puede ser usada en bloques de transacción

UPDATE fitxa
SET equip = 11
WHERE dni = 38624852;

agenda=# INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
agenda-# VALUES (38624852, 'ALVARO', 'RAMIREZ AUDIGE', 'FUENCARRAL, 33', '912451168', 11, 'MADRID', '1976-09-10');
INSERT 0 1
agenda=# SELECT dni, nom, equip FROM fitxa WHERE dni = 38624852;
   dni    |  nom   | equip
----------+--------+-------
 38624852 | ALVARO |    11
(1 row)

COMMIT;

agenda=# SELECT * FROM fitxa ORDER BY dni;
   dni    |     nom     |     cognoms      |          adreca          |   telefon    | provincia | data_naix  | equip
----------+-------------+------------------+--------------------------+--------------+-----------+------------+-------
  3421232 | LUIS MIGUEL | ACEDO GÓMEZ      | GUZMÁN EL BUENO, 90      | 969-23-12-56 |           | 1970-05-05 |     1
  4864868 | BEATRIZ     | SANCHO MANRIQUE  | ZURRIAGA, 25             | 93-232-12-12 | BCN       | 1978-07-06 |     2
 14948992 | SANDRA      | MARTÍN GONZÁLEZ  | PABLO NERUDA, 15         | 916581515    | MADRID    | 1970-05-05 |     6
 15756214 | MIGUEL      | CAMARGO ROMÁN    | ARMADORES, 1             | 949488588    |           | 1985-12-12 |     7
 21158230 | SERGIO      | ALFARO IBIRICU   | AVENIDA DEL EJERCITO, 76 | 934895855    | BCN       | 1987-11-11 |     8
 34225234 | ALEJANDRO   | ALCOCER JARABO   | LEONOR DE CORTINAS, 7    | 935321211    | MADRID    | 1970-05-05 |     9
 38624852 | ALVARO      | RAMIREZ AUDIGE   | FUENCARRAL, 33           | 912451168    | MADRID    | 1976-09-10 |    11
 48488588 | JESUS       | BOBADILLA SANCHO | GAZTAMBIQUE, 32          | 913141111    | MADRID    | 1970-05-05 |    13
(8 rows)

INSERT INTO fitxa (dni, nom, cognoms, adreca, telefon, equip, provincia, data_naix)
VALUES (98987765, 'PEDRO', 'RUIZ', 'RUIZ SOL, 43', '91-656-43-32', 12, 'MADRID', '1976-09-10');


agenda=# SELECT * FROM fitxa WHERE dni = 98987765;
   dni    |  nom  | cognoms |    adreca    |   telefon    | provincia | data_naix  | equip
----------+-------+---------+--------------+--------------+-----------+------------+-------
 98987765 | PEDRO | RUIZ    | RUIZ SOL, 43 | 91-656-43-32 | MADRID    | 1976-09-10 |    12
(1 row)

\q

psql -U agenda -W -d agenda

agenda=# SELECT * FROM fitxa WHERE dni = 98987765;
   dni    |  nom  | cognoms |    adreca    |   telefon    | provincia | data_naix  | equip
----------+-------+---------+--------------+--------------+-----------+------------+-------
 98987765 | PEDRO | RUIZ    | RUIZ SOL, 43 | 91-656-43-32 | MADRID    | 1976-09-10 |    12
(1 row)
