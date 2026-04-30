psql -U postgres

CREATE DATABASE institut;
CREATE USER institut WITH SUPERUSER CREATEROLE ENCRYPTED PASSWORD 'institut';
ALTER DATABASE institut OWNER TO institut;
GRANT ALL PRIVILEGES ON DATABASE institut TO institut;

CREATE TABLE PERSONA(
   DNI VARCHAR(9) NOT NULL,
   NOM VARCHAR(25) NOT NULL,
   PERIMERCOGNOM VARCHAR(25) NOT NULL,
   SEGONCOGNOM VARCHAR(25) NOT NULL,
   ADRECA VARCHAR(25),
   TELEFON NUMERIC(10),
   CONSTRAINT PK_PERSONA PRIMARY KEY (DNI),
   CONSTRAINT CHK_NOM CHECK(NOM = UPPER(NOM)),
    CONSTRAINT CHK_PRICOGNOM CHECK(PERIMERCOGNOM = UPPER(PERIMERCOGNOM)),
    CONSTRAINT CHK_SEGCOGNOM CHECK(SEGONCOGNOM = UPPER(SEGONCOGNOM)),
CONSTRAINT CHK_TELEFON CHECK(LENGTH(TELEFON::TEXT) <= 10)
);

CREATE TABLE PROFE(
   DNIPROFE VARCHAR(9) NOT NULL,
   ESPECIALITAT VARCHAR(25) NOT NULL,
   CONSTRAINT PK_PROFE PRIMARY KEY (DNIPROFE),
   CONSTRAINT FK_PROFE_PER_DNI FOREIGN KEY(DNIPROFE) REFERENCES PERSONA(DNI),
CONSTRAINT CHK_ESP CHECK( LENGTH(ESPECIALITAT) <=80)
);

CREATE TABLE ALUMNE(
   DNIALUMNE VARCHAR(9) NOT NULL,
   DATANAIXEMENT DATE NOT NULL,
   DNIDELEGAT VARCHAR(9) NOT NULL,
   CONSTRAINT PK_ALUMNE PRIMARY KEY (DNIALUMNE),
   CONSTRAINT FK_ALUMNE_PER_DNI FOREIGN KEY(DNIALUMNE) REFERENCES PERSONA(DNI),
   CONSTRAINT FK_ALUMNE_DELEGAT_DNI FOREIGN KEY(DNIDELEGAT) REFERENCES ALUMNE(DNIALUMNE)
);

CREATE TABLE ASIGNATURA(
   CODI VARCHAR(5) NOT NULL,
   NOM VARCHAR(25),
   CONSTRAINT PK_ASIGNATURA PRIMARY KEY(CODI)
);

CREATE TABLE AULA(
   NUMERO NUMERIC(5),
   METRESQUADRATS INT DEFAULT 20,
   CONSTRAINT PK_AULA PRIMARY KEY(NUMERO),
   CONSTRAINT CHK_METRESQUADRATS CHECK(METRESQUADRATS > 0),
   CONSTRAINT CHK_METRESQUDRATS_VALOR CHECK(METRESQUADRATS IN (20,25,30,35,40))
);

CREATE TABLE MODUL(
   CODI VARCHAR(5) NOT NULL,
   NOM VARCHAR(25),
   NUMEROAULA NUMERIC(5),
   CONSTRAINT PK_MODUL PRIMARY KEY(CODI),
   CONSTRAINT FK_MODUL_AULA_NUMERO FOREIGN KEY(NUMEROAULA) REFERENCES AULA(NUMERO)
);

CREATE TABLE Ensenya(
  DNIPROFE VARCHAR(9),
  CODIASIGNATURA VARCHAR(5),
  CONSTRAINT PK_Ensenya PRIMARY KEY(DNIPROFE,CODIASIGNATURA),
  CONSTRAINT FK_Ensenya_PROFE_DNI FOREIGN KEY(DNIPROFE) REFERENCES PERSONA(DNI),
  CONSTRAINT FK_Ensenya_ASIG_CODI FOREIGN KEY(CODIASIGNATURA) REFERENCES ASIGNATURA(CODI)
);

CREATE TABLE Matriculado(
  DNIALUMNE VARCHAR(9),
  CODIASIGNATURA VARCHAR(5),
  CONSTRAINT PK_Matriculado PRIMARY KEY(DNIALUMNE,CODIASIGNATURA),
  CONSTRAINT FK_Ensenya_ALUMNE_DNI FOREIGN KEY(DNIALUMNE) REFERENCES PERSONA(DNI),
  CONSTRAINT FK_Ensenya_ASIG_CODI FOREIGN KEY(CODIASIGNATURA) REFERENCES ASIGNATURA(CODI)
);

CREATE TABLE Pertanye(
  CODIASIGNATURA VARCHAR(5),
  CODIMODUL VARCHAR(5),
  CONSTRAINT PK_Pertanye PRIMARY KEY(CODIASIGNATURA,CODIMODUL),
  CONSTRAINT FK_Pertanye_ASIG_CODI FOREIGN KEY(CODIASIGNATURA) REFERENCES ASIGNATURA(CODI),
  CONSTRAINT FK_Pertanye_MODUL_CODI FOREIGN KEY(CODIMODUL) REFERENCES MODUL(CODI)
);

\d
/*
            List of relations
 Schema |    Name     | Type  |  Owner
--------+-------------+-------+----------
 public | alumne      | table | institut
 public | asignatura  | table | institut
 public | aula        | table | institut
 public | ensenya     | table | institut
 public | matriculado | table | institut
 public | modul       | table | institut
 public | persona     | table | institut
 public | pertanye    | table | institut
 public | profe       | table | institut
(9 rows)
*/

\d asignatura
/*
                    Table "public.asignatura"
 Column |         Type          | Collation | Nullable | Default
--------+-----------------------+-----------+----------+---------
 codi   | character varying(5)  |           | not null |
 nom    | character varying(25) |           |          |
Indexes:
    "pk_asignatura" PRIMARY KEY, btree (codi)
Referenced by:
    TABLE "matriculado" CONSTRAINT "fk_ensenya_asig_codi" FOREIGN KEY (codiasignatura) REFERENCES asignatura(codi)
    TABLE "ensenya" CONSTRAINT "fk_ensenya_asig_codi" FOREIGN KEY (codiasignatura) REFERENCES asignatura(codi)
    TABLE "pertanye" CONSTRAINT "fk_pertanye_asig_codi" FOREIGN KEY (codiasignatura) REFERENCES asignatura(codi)
*/

\d aula
/*
                      Table "public.aula"
     Column     |     Type     | Collation | Nullable | Default
----------------+--------------+-----------+----------+---------
 numero         | numeric(5,0) |           | not null |
 metresquadrats | integer      |           |          | 20
Indexes:
    "pk_aula" PRIMARY KEY, btree (numero)
Check constraints:
    "chk_metresquadrats" CHECK (metresquadrats > 0)
    "chk_metresqudrats_valor" CHECK (metresquadrats = ANY (ARRAY[20, 25, 30, 35, 40]))
Referenced by:
    TABLE "modul" CONSTRAINT "fk_modul_aula_numero" FOREIGN KEY (numeroaula) REFERENCES aula(numero)
*/
