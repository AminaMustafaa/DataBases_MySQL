Ex 1:

psql -U postgres
CREATE DATABASE biblio;
CREATE USER biblio WITH SUPERUSER CREATEROLE ENCRYPTED PASSWORD 'biblio';
ALTER DATABASE biblio OWNER TO biblio;
GRANT ALL PRIVILEGES ON DATABASE biblio TO biblio;
\q
psql -U biblio -W -d biblio


 CREATE TABLE Soci(
     idsoci SERIAL NOT NULL,
     nom varchar(30),
     cognom varchar(50),
     dni varchar(9) NOT NULL UNIQUE,
     telefon numeric(9) NOT NULL UNIQUE,
     email varchar(35) NOT NULL UNIQUE,
     constraint PK_soci PRIMARY KEY(idsoci)
);


CREATE TABLE Llibre(
     idllibre numeric(15) NOT NULL,
     isbn  numeric(25) NOT NULL UNIQUE,
     titol varchar(70),
     autor varchar(60),
     constraint PK_llibre PRIMARY KEY(idllibre)
);


 CREATE TABLE Prestec (
     idprestec  numeric(35) NOT NULL,
     idllibre  numeric(15) ,
     dataPres DATE,
     dataRet DATE,
     idsoci INT,
     estat CHAR(3),
     penalitzacio  numeric(10) NOT NULL DEFAULT 20,
     constraint PK_prestec PRIMARY KEY(idprestec),
    CONSTRAINT FK_llibre FOREIGN KEY(idllibre) REFERENCES Llibre(idllibre),
    CONSTRAINT FK_soci FOREIGN KEY(idsoci) REFERENCES Soci(idsoci),
   CONSTRAINT CHK_ESTAT CHECK(ESTAT IN ('RET’, 'PEN')),
   CONSTRAINT chk_Pen CHECK(penalitzacio > 0)
);


biblio=# \dt
         List of relations
 Schema |  Name   | Type  | Owner
--------+---------+-------+--------
 public | llibre  | table | biblio
 public | prestec | table | biblio
 public | soci    | table | biblio
(3 rows)


Ex 2:
ALTER TABLE Prestec 
DROP CONSTRAINT CHK_ESTAT;


ALTER TABLE Prestec 
ADD CONSTRAINT  state_ck CHECK(ESTAT IN ('REP’, 'PEN'));
ALTER TABLE


biblio=# \d Prestec
                    Table "public.prestec"
    Column    |     Type      | Collation | Nullable | Default
--------------+---------------+-----------+----------+---------
 idprestec    | numeric(35,0) |           | not null |
 idllibre     | numeric(15,0) |           |          |
 datapres     | date          |           |          |
 dataret      | date          |           |          |
 idsoci       | integer       |           |          |
 estat        | character(3)  |           |          |
 penalitzacio | numeric(10,0) |           | not null | 20
Indexes:
    "pk_prestec" PRIMARY KEY, btree (idprestec)
Check constraints:
    "chk_pen" CHECK (penalitzacio > 0::numeric)
    "state_ck" CHECK (estat = ANY (ARRAY['REP'::bpchar, 'PEN'::bpchar]))
Foreign-key constraints:
    "fk_llibre" FOREIGN KEY (idllibre) REFERENCES llibre(idllibre)
    "fk_soci" FOREIGN KEY (idsoci) REFERENCES soci(idsoci)


Ex 3:
ALTER TABLE Llibre
DROP COLUMN autor;
ALTER TABLE


biblio=# \d Llibre
                       Table "public.llibre"
  Column  |         Type          | Collation | Nullable | Default
----------+-----------------------+-----------+----------+---------
 idllibre | numeric(15,0)         |           | not null |
 isbn     | numeric(25,0)         |           | not null |
 titol    | character varying(70) |           |          |
Indexes:
    "pk_llibre" PRIMARY KEY, btree (idllibre)
    "llibre_isbn_key" UNIQUE CONSTRAINT, btree (isbn)
Referenced by:
    TABLE "prestec" CONSTRAINT "fk_llibre" FOREIGN KEY (idllibre) REFERENCES llibre(idllibre)


Ex 4:
ALTER TABLE Llibre
ADD COLUMN autor VARCHAR(90);


biblio=# \d Llibre
                       Table "public.llibre"
  Column  |         Type          | Collation | Nullable | Default
----------+-----------------------+-----------+----------+---------
 idllibre | numeric(15,0)         |           | not null |
 isbn     | numeric(25,0)         |           | not null |
 titol    | character varying(70) |           |          |
 autor    | character varying(90) |           |          |
Indexes:
    "pk_llibre" PRIMARY KEY, btree (idllibre)
    "llibre_isbn_key" UNIQUE CONSTRAINT, btree (isbn)
Referenced by:
    TABLE "prestec" CONSTRAINT "fk_llibre" FOREIGN KEY (idllibre) REFERENCES llibre(idllibre)


Ex 5:
ALTER TABLE Prestec
ADD CONSTRAINT CHK_dataret CHECK(dataRet > dataPres);


biblio=# \d Prestec
                    Table "public.prestec"
    Column    |     Type      | Collation | Nullable | Default
--------------+---------------+-----------+----------+---------
 idprestec    | numeric(35,0) |           | not null |
 idllibre     | numeric(15,0) |           |          |
 datapres     | date          |           |          |
 dataret      | date          |           |          |
 idsoci       | integer       |           |          |
 estat        | character(3)  |           |          |
 penalitzacio | numeric(10,0) |           | not null | 20
Indexes:
    "pk_prestec" PRIMARY KEY, btree (idprestec)
Check constraints:
    "chk_dataret" CHECK (dataret > datapres)
    "chk_pen" CHECK (penalitzacio > 0::numeric)
    "state_ck" CHECK (estat = ANY (ARRAY['REP'::bpchar, 'PEN'::bpchar]))
Foreign-key constraints:
    "fk_llibre" FOREIGN KEY (idllibre) REFERENCES llibre(idllibre)
    "fk_soci" FOREIGN KEY (idsoci) REFERENCES soci(idsoci)


Ex 6:
ALTER TABLE Prestec
ALTER COLUMN idsoci SET DATA TYPE NUMERIC(35);
ERROR:  la restricción de llave foránea «fk_soci» no puede ser implementada
DETAIL:  Las columnas llave «idsoci» y «idsoci» son de tipos incompatibles: numeric y intege


ALTER TABLE Prestec
ALTER COLUMN idsoci TYPE NUMERIC USING idsoci::NUMERIC(35);


Ex 7:
biblio=# INSERT INTO Soci  (nom,cognom,dni,telefon,email) VALUES
biblio-# (‘anna’,’walter’,’23434566Z’,765456543,’anna@gmail.com’),
biblio-# (‘laura’,’p’,’2346789M’,765336543,’laura@gmail.com’),
biblio-# (‘amina’,’m’,’23434598U’,765412343,’amina@gmail.com’),
biblio-# (‘marta’,’lucea’,’23434876A’,765456123,’marta@gmail.com’),
biblio-# (‘jana’,’m’,’23434566P’,765457895,’jana@gmail.com’);
INSERT 0 5


Ex 8:
INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(2121213, 0-7645-2641-22, ‘Preludi de la fundació’, ‘Isaac Asimov’);


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(2124215 ,0-7645-2481-1, ‘Estranger’, ‘Albert Camus’);


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(2123217 ,0-7645-2633-3, ‘Jo Claudi’ ,‘Robert Graves’);


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(2121213 ,0-7645-2641-3,‘Ulises’, ‘James Joyce’);
ERROR: porque ya existe id 2121213 y es clau primaria y por esto tiene que ser UNIQUE.


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(2126219, 0-7645-34641-11, ‘Els miserables’ ,‘Victor Hugo’);


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(21292110 ,0-8445-2641-45 ,‘Rayuela’ ,‘Julio Cortázar’);


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(21212124, 0-7645-2633-3 ,‘El vell i el mar’ ,‘Ernest Hemingway’);
ERROR:  llave duplicada viola restricción de unicidad «llibre_isbn_key»
DETAIL:  Ya existe la llave (isbn)=(-10281).
=> porque ya existe isbn 0-7645-2633-3 y es un campo UNIQUE.


INSERT INTO Llibre (idllibre,isbn,titol,autor) VALUES
(212123234 ‘La taronja mecànica’ ,‘Anthony Burgess’);
ERROR:  error de sintaxis en o cerca de «'La taronja mec.nica'»
LINE 2: (212123234 'La taronja mec.nica' ,'Anthony Burgess');


Razon: porque isbn is obligatori


.biblio=# SELECT * FROM Llibre;
 idllibre |  isbn  |         titol          |     autor
----------+--------+------------------------+----------------
  2121213 | -10308 | Preludi de la fundació | Isaac Asimov
  2124215 | -10127 | Estranger              | Albert Camus
  2123217 | -10281 | Jo Claudi              | Robert Graves
  2126219 | -42297 | Els miserables         | Victor Hugo
 21292110 | -11131 | Rayuela                | Julio Cortázar
(5 rows)


Ex 9:
CREATE SEQUENCE idprestec_seq
INCREMENT 10
START WITH 50
MAXVALUE 9000000;


Ex 10:
INSERT INTO Prestec (idprestec, idllibre, datapres, dataRet, idsoci, estat, penalitzacio) VALUES
(NEXTVAL('idprestec_seq'),2123217, ‘2017-01-29’ , ‘2017-05-28’, 3 , ‘RET’, 50);
ERROR:  el nuevo registro para la relación «prestec» viola la restricción «check» «state_ck»
DETAIL:  La fila que falla contiene (50, 2123217, 2017-01-29, 2017-05-28, 3, RET, 50).
EXPLICACION: estat solo puede ser ‘REP’  o ‘PEN’


INSERT INTO Prestec (idprestec, idllibre, datapres, dataRet, idsoci, estat, penalitzacio) VALUES
(NEXTVAL('idprestec_seq'),21331216, ‘2021-08-19’, ‘2021-12-08’, 1 ,’PEN’ ,30);
ERROR:  inserción o actualización en la tabla «prestec» viola la llave foránea «fk_llibre»
DETAIL:  La llave (idllibre)=(21331216) no está presente en la tabla «llibre».
EXPLICACION: lo detalle del terminal que con este  idllibre no existe un libro en taula Llibre


INSERT INTO Prestec (idprestec, idllibre, datapres, dataRet, idsoci, estat, penalitzacio) VALUES
(NEXTVAL('idprestec_seq'),21292110,’2019-09-25’ ,‘2019-12-24’ ,2 ,‘PEN’);
ERROR:  INSERT tiene más columnas de destino que expresiones
LINE 1: ...stec, idllibre, datapres, dataRet, idsoci, estat, penalitzac...
penalitzacio e no null
EXPLICACION: penalitzacio no esta(y es un camp obligatorio)
—at home


INSERT INTO Prestec (idprestec,idllibre,dataPres, dataRet, idsoci, estat, penalitzacio) VALUES 
(NEXTVAL(‘idprestec_seq’), 2123217, ‘2017-03-14’, ‘2017-03-11’, 2, ‘RET’, 50 );
ERROR:  el nuevo registro para la relación «prestec» viola la restricción «check» «chk_dataret»
DETAIL:  La fila que falla contiene (70, 2123217, 2017-03-14, 2017-03-11, 2, RET, 50).
EXPLICACION: dataRet es gran/antes que dataPres


INSERT INTO Prestec (idprestec,idllibre,dataPres, dataRet, idsoci, estat, penalitzacio) VALUES 
(NEXTVAL(‘idprestec_seq’), 2124215, ‘2019-08-14’, ‘2020-01-05’, 1, ‘SET’);
ERROR:  INSERT tiene más columnas de destino que expresiones
LINE 1: ...restec,idllibre,dataPres, dataRet, idsoci, estat, penalitzac...
EXPLICACION: estat solo puede ser ‘REP’  o ‘PEN’ y penalitzacio no esta(y es un camp obligatorio)


INSERT INTO Prestec (idprestec,idllibre,dataPres, dataRet, idsoci, estat, penalitzacio) VALUES 
(NEXTVAL(‘idprestec_seq’), 2123217, ‘2017-01-02’, ‘01-02-2017’, 8, ‘PEN’, 30);
=> INSERT 0 1


INSERT INTO Prestec (idprestec,idllibre,dataPres, dataRet, idsoci, estat, penalitzacio) VALUES 
(NEXTVAL(‘idprestec_seq’), 2121213, ‘2016-04-04’, ‘2016-11-06’, 4, ‘RET’);
ERROR:  INSERT tiene más columnas de destino que expresiones
LINE 1: ...restec,idllibre,dataPres, dataRet, idsoci, estat, penalitzac...
EXPLICACION: penalitzacio no esta(y es un camp obligatorio)


biblio=# SELECT * FROM Prestec;
 idprestec | idllibre |  datapres  |  dataret   | idsoci | estat | penalitzacio
-----------+----------+------------+------------+--------+-------+--------------
        80 |  2123217 | 2017-01-02 | 2017-02-01 |      8 | PEN   |           30
(1 row)


Ex 11:
UPDATE Prestec SET estat= ‘PEN’ WHERE penalitzacio > 10;
UPDATE 1
biblio=# SELECT * FROM Prestec WHERE penalitzacio > 10;
 idprestec | idllibre |  datapres  |  dataret   | idsoci | estat | penalitzacio
-----------+----------+------------+------------+--------+-------+--------------
        80 |  2123217 | 2017-01-02 | 2017-02-01 |      8 | PEN   |           30
(1 row)




PRIMERO PARA VER LOS DATOS DE LA TAULA;        


biblio=# SELECT * FROM Llibre;
 idllibre |  isbn  |         titol          |     autor
----------+--------+------------------------+----------------
  2121213 | -10308 | Preludi de la fundació | Isaac Asimov
  2124215 | -10127 | Estranger              | Albert Camus
  2123217 | -10281 | Jo Claudi              | Robert Graves
  2126219 | -42297 | Els miserables         | Victor Hugo
 21292110 | -11131 | Rayuela                | Julio Cortázar
(5 rows)


Ex 12:
biblio=# DELETE FROM Llibre WHERE idllibre = 2126219;
DELETE 1
biblio=# SELECT * FROM Llibre;
 idllibre |  isbn  |         titol          |     autor
----------+--------+------------------------+----------------
  2121213 | -10308 | Preludi de la fundació | Isaac Asimov
  2124215 | -10127 | Estranger              | Albert Camus
  2123217 | -10281 | Jo Claudi              | Robert Graves
 21292110 | -11131 | Rayuela                | Julio Cortázar
(4 rows)


Ex 13:
DROP TABLE Llibre;
ERROR:  no se puede eliminar tabla llibre porque otros objetos dependen de él
DETAIL:  restricción «fk_llibre» en tabla prestec depende de tabla llibre
HINT:  Use DROP ... CASCADE para eliminar además los objetos dependientes.


Ex 14:
DELETE FROM Llibre;
ERROR:  update o delete en «llibre» viola la llave foránea «fk_llibre» en la tabla «prestec»
DETAIL:  La llave (idllibre)=(2123217) todavía es referida desde la tabla «prestec».
EXPLICACION: No se puede eliminar valors del la taula Llibre porque hay valors en la taula Prestec que estan relacionada con la taula Llibre, y esto viola la restriccion de la clau forania.


Ex 15:
CREATE VIEW telfsoci AS(SELECT nom,cognom,telefon FROM Soci);


CREATE VIEW
biblio=# SELECT * FROM telfsoci;
  nom  | cognom |  telefon
-------+--------+-----------
 anna  | walter | 765456543
 laura | p      | 765336543
 amina | m      | 765412343
 marta | lucea  | 765456123
 jana  | m      | 765457895
(5 rows)


Ex 16:
CREATE VIEW socipen AS SELECT Soci.nom, Soci.cognom, Soci.telefon FROM Soci, Prestec WHERE Soci.idsoci = Prestec.idsoci AND Prestec.penalitzacio > 20);
CREATE VIEW
biblio=# SELECT * FROM socipen;
 nom  | cognom |  telefon
------+--------+-----------
 anna | walter | 765456543
(1 row)




Ex 17:
CREATE UNIQUE INDEX isbn_idx ON Llibre(isbn);
CREATE INDEX
biblio=# \d Llibre
                       Table "public.llibre"
  Column  |         Type          | Collation | Nullable | Default
----------+-----------------------+-----------+----------+---------
 idllibre | numeric(15,0)         |           | not null |
 isbn     | numeric(25,0)         |           | not null |
 titol    | character varying(70) |           |          |
 autor    | character varying(90) |           |          |
Indexes:
    "pk_llibre" PRIMARY KEY, btree (idllibre)
    "isbn_idx" UNIQUE, btree (isbn)
    "llibre_isbn_key" UNIQUE CONSTRAINT, btree (isbn)
Referenced by:
    TABLE "prestec" CONSTRAINT "fk_llibre" FOREIGN KEY (idllibre) REFERENCES llibre(idllibre)


Ex 18:
CREATE INDEX autor_idx ON Llibre(autor);
CREATE INDEX
biblio=# \d Llibre
                       Table "public.llibre"
  Column  |         Type          | Collation | Nullable | Default
----------+-----------------------+-----------+----------+---------
 idllibre | numeric(15,0)         |           | not null |
 isbn     | numeric(25,0)         |           | not null |
 titol    | character varying(70) |           |          |
 autor    | character varying(90) |           |          |
Indexes:
    "pk_llibre" PRIMARY KEY, btree (idllibre)
    "autor_idx" btree (autor)
    "isbn_idx" UNIQUE, btree (isbn)
    "llibre_isbn_key" UNIQUE CONSTRAINT, btree (isbn)
Referenced by:
    TABLE "prestec" CONSTRAINT "fk_llibre" FOREIGN KEY (idllibre) REFERENCES llibre(idllibre)




biblio=#


Ex 19:
UPDATE Llibre SET idllibre = 4121214 WHERE idllibre = 2121213 ;


biblio=# UPDATE Llibre SET idllibre = 4121214 WHERE idllibre = 2121213 ;
UPDATE 1
biblio=# SELECT * FROM llibre WHERE idllibre = 4121214;
 idllibre |  isbn  |         titol          |    autor
----------+--------+------------------------+--------------
  4121214 | -10308 | Preludi de la fundació | Isaac Asimov
(1 row)


/... Ex 20: …*/
T1:
La taula tiene una fila con los datos propocionados.


T2:
Vamos a ver una fila con los mismos datos.


T3:
Se eliminara la unica fila que tiene la taula.


T4:
La taula esta buida otra vez porque Rollback deshacer todos los pasos(T1, T2, T3) y hemos empezado con la tuala buida.


T5:
Se insertera estos datos proporcionados.


T6:
Commit hace que los cambios sean permanentes.
T7:
Vamos a ver una fila con los mismos datos con  id='50'.


T8:
Se cambiara el titlo de el libro.


T9: 
Rollback restaurará la tabla hasta el último COMMIT.


T10:
Nos veremos unica fila con el titlo  ’Introducció a Oracle II’


T11,T12:
Inserterar estos datos en la taula.


T13:
Con este SAVEPOINT (intA) la taula tiene 3 filas con ids(50,60,70).


T14:
Inserterar estos datos en la taula.


T15:
Vamos a restaurarar SAVEPOINT (intA)  =>  3 filas con ids(50,60,70) y hemos perdido el id 80 porque hasta intA no estaba


T16:
Cambiara el autor=’Belen’ WHERE isbn=’12345680’ y antes era autor=’Francesc’


T17:
Todos los cambios ya estan  permanentes con el Commit.
y la taula tiene 3 filas con ids(50,60,70) y el id=60 con autor=’Belen’


T18:
No se puede restaurar el SAVEPOINT intA porque ya no existe despues del COMMIT del T17 y la taula tiene 3 filas (ids 50,60,70) y el id=60 mantiene autor=’Belen’.