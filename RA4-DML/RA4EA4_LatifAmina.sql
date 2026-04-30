psql -U postgres
CREATE DATABASE bicirent;
CREATE USER bicirent WITH SUPERUSER CREATEROLE ENCRYPTED PASSWORD 'bicirent';
ALTER DATABASE bicirent OWNER TO bicirent;
GRANT ALL PRIVILEGES ON DATABASE bicirent TO bicirent;
\q
psql -U bicirent -W -d bicirent

--Ex 1:
CREATE TABLE Client(
     idclient SERIAL,
     nom varchar(30) NOT NULL,
     cognom1 varchar(40) NOT NULL,
     cognom2 varchar(40) NOT NULL,
     dni varchar(10) UNIQUE,
     telefon numeric(10) UNIQUE,
     email varchar(35)  UNIQUE,
     constraint PK_client PRIMARY KEY(idclient)
);


CREATE TABLE Bicicleta(
     idbici numeric(15),
     marca varchar(30) NOT NULL,
     model varchar(30) ,
     preu DOUBLE PRECISION NOT NULL DEFAULT 250,
     constraint PK_bici PRIMARY KEY(idbici),
     CONSTRAINT chk_preu CHECK(preu > 0)
);


CREATE TABLE Lloguer(
     idlloguer numeric(35),
     bici numeric(35) NOT NULL,
     datalloguer DATE DEFAULT CURRENT_DATE,
     dataret DATE,
     client INT NOT NULL,
     retorn CHAR(3)  NOT NULL,
     penalitzacio numeric(20),
     preu numeric(15) NOT NULL,
     constraint PK_lloguer PRIMARY KEY(idlloguer),
     CONSTRAINT CHK_RET CHECK(RETORN IN ('RET', 'PEN')),
     CONSTRAINT chk_PREU CHECK(preu > 0),
     CONSTRAINT FK_bici FOREIGN KEY(bici) REFERENCES Bicicleta(idbici),
     CONSTRAINT FK_client FOREIGN KEY(client) REFERENCES Client(idclient)
);

--Ex 2:
\d

--Ex 3:
ALTER TABLE LLOGUER
DROP CONSTRAINT CHK_RET;

ALTER TABLE LLOGUER
ADD CONSTRAINT  ck_ret CHECK(retorn IN ('REP', 'PEN'));
ALTER TABLE

\d llogue


--Ex 4:
ALTER TABLE Lloguer DROP COLUMN preu;

--Ex 5:
ALTER TABLE Lloguer
ADD COLUMN preu DOUBLE PRECISION NOT NULL;
\d lloguer

--Ex 6:
ALTER TABLE Lloguer
ADD CONSTRAINT CHK_preu CHECK(preu > 0);
\d lloguer

--Ex 7:
ALTER TABLE LLoguer
ADD CONSTRAINT CHK_dataret CHECK(dataret > datalloguer);
\d Lloguer

--Ex 8:
ALTER TABLE LLoguer
ALTER COLUMN client SET DATA TYPE NUMERIC(35);
--no hace el cambio porque esta relacionada con otra taula también

--Ex 9:
INSERT INTO client (nom,cognom1,cognom2,dni,telefon,email) VALUES
('anna','walter','hh','23434566Z',765456543,'anna@gmail.com');

INSERT INTO client (nom,cognom1,cognom2,dni,telefon,email) VALUES
('laura','p','gg','2346789M',765336543,'laura@gmail.com');

INSERT INTO client (nom,cognom1,cognom2,dni,telefon,email) VALUES
('amina','m','jj','23434598U',765412343,'amina@gmail.com');

INSERT INTO client (nom,cognom1,cognom2,dni,telefon,email) VALUES
('marta','lucea','kk','23434876A',765456123,'marta@gmail.com');

INSERT INTO client (nom,cognom1,cognom2,dni,telefon,email) VALUES
('jana','m','oo','23434566P',765457895,'jana@gmail.com');
INSERT 0 1

--Ex 10:
INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(333456, 'Acepac', 'XTS23', 1500); 
--yes

INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(4233456, 'Aevor', 'Alpine', 2000);
--yes

INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(5633456, 'BTH',null ,3000);
--yes
INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(333774, 'Capsuled', 'Lumen', 0);
--no
INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(24334562, 'Lazer', null ,2500);
--yes
INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(333456, 'FAZUA', 'Remix', 1700);
--no ya exite llave 333456
INSERT INTO bicicleta(idbici,marca, model, preu) VALUES
(33334568, 'Octane One', 'Collage', default);
--yes

--Ex 11:
CREATE SEQUENCE idlloguer_seq
INCREMENT 10
START WITH 100
MAXVALUE 99999999;

--Ex12:
INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu) VALUES
(NEXTVAL('idlloguer_seq'), 4233456, '2017-01-29', '2017-05-28', 3, 'RET', 0, 200 );
--yes

INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu)  VALUES
(NEXTVAL('idlloguer_seq'), 333456, '2019-07-14', '2019-08-20', 10, 'RET', 0, 400);
--yes

INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu)  VALUES
(NEXTVAL('idlloguer_seq'),4233456, '2020-06-21', '2020-09-12', 2, 'RET', 50, 300);
--yes

INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu)  VALUES
(NEXTVAL('idlloguer_seq'),33334568, '2021-04-20', '2021-02-02', 2, 'RET', 0, 260);
--No restreccion de CHK_dataret

INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu) VALUES
(NEXTVAL('idlloguer_seq'),333456, '2022-06-20', '2022-07-01', 1, 'PEN', 0, default);
--No preu es obligatorio y no tiene valor por defecto

INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu)  VALUES
(NEXTVAL('idlloguer_seq'),333456, '2023-09-13', '2023-10-11', 2, 'SET', 100, 370);
--No restreccion de CHK_dataret

INSERT INTO Lloguer (idlloguer,bici, datalloguer, dataret, client, retorn, penalitzacio, preu)  VALUES
(NEXTVAL('idlloguer_seq'),5633456, '2020-09-13', '2020-10-11', 2, 'PEN', 100, 500);
--yes

--Ex 13:
SELECT * FROM Lloguer WHERE preu > 0;

--Ex 14:
DELETE FROM Bicicleta WHERE idbici = 2126219;
DELETE 0 

--Ex 15:
DROP TABLE Client;
--NO SE PUEDE porque otros objectos depende de el, viola el restriccion de clau forania

--Ex 16;
DELETE FROM Bicicleta;
DELETE 5

--Ex 17:
CREATE VIEW telfclient AS SELECT  nom, cognom1, telefon FROM Client;
CREATE VIEW

--Ex 18:
CREATE UNIQUE  INDEX cognom_idx ON  CLIENT(cognom1);
--NO SE PUEDE PORQUE YA EXISTE UN VALOR DUPLICADO

--Ex 19:
UPDATE Bicicleta SET idbici= 2233456 WHERE idbici =4233456;
UPDATE 0
--PORQUE NO HAY ID=2233456 EN LA TAULA

--Ex 20:

--T1:
--lA TAULA TIENE UNA FILA CON ESTOS DATOS

--T2:
--aparecera la unica fila

--T3:
--Se eliminara la unica fila

--T4:
--estamos con la taula buida otra vez con que hemos empezado

--T5:
--lA TAULA TIENE UNA FILA CON ESTOS DATOS

--T6:
--ya la tula tiene esta fila permanente porque hemos hecho un COMMIT



