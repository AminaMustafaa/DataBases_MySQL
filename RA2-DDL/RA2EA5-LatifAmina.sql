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

\d fitxa

--afegir un camp nou (cp)
ALTER TABLE FITXA
ADD COLUMN cp VARCHAR(5);
\d fitxa

--cambia nombre del camp cp a  Codi_Postal
ALTER TABLE FITXA
RENAME COLUMN cp TO Codi_Postal;
\d fitxa

--cambia nom del camp
ALTER TABLE FITXA
RENAME CONSTRAINT PK_FITXA TO PrimKey_Fitxa;
\d fitxa

--cambia  codi_postal varchar de (5) a (10)
ALTER TABLE FITXA
ALTER COLUMN Codi_Postal TYPE VARCHAR(10);
\d fitxa

--cambia  codi_postal varchar de (10) a numeric(5)
ALTER TABLE FITXA
ALTER COLUMN CODI_POSTAL TYPE NUMERIC(5)
ALTER COLUMN CODI_POSTAL TYPE NUMERIC(5);
--ERROR:  error de sintaxis en o cerca de «ALTER»
LINE 3: ALTER COLUMN CODI_POSTAL TYPE NUMERIC(5);
ALTER TABLE FITXA
ALTER COLUMN Codi_Postal TYPE NUMERIC(5)
USING NULLIF(TRIM(Codi_Postal), '')::NUMERIC;
\d fitxa

--anadir nuevo check
ALTER TABLE FITXA
ADD CONSTRAINT CK_Upper_Prov
CHECK (Provincia = UPPER(Provincia));
\d fitxa

--eleminar el check
ALTER TABLE FITXA
DROP CONSTRAINT CK_Upper_Prov;
ALTER TABLE
\d fitxa

--cambia  nombre de la taula
ALTER TABLE FITXA
RENAME TO ENTRADA;
\d entrada

--eliminar la taula
DROP TABLE ENTRADA;
\d entrada
--Did not find any relation named "entrada".
\q
