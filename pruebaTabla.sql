CREATE DATABASE gestionacademica;
USE gestionacademica;

CREATE TABLE carreras (
	id int(4) PRIMARY KEY NOT NULL,
    nombre_carrera varchar(60) NOT NULL,
    duracion tinyint(1) NOT NULL,
    departamento varchar(60) NOT NULL
);

CREATE TABLE alumnos (
	id int(4) PRIMARY KEY NOT NULL,
    nombre varchar(50) NOT NULL,
    apellido varchar(50) NOT NULL,
    edad int(2) NOT NULL,
    id_carrera int(4) NOT NULL
);

CREATE TABLE asignaturas (
	id int(4) PRIMARY KEY NOT NULL,
    nombre varchar(40) NOT NULL,
    creditos int(4) NOT NULL,
    id_carrera int(4) NOT NULL
);

ALTER TABLE alumnos ADD CONSTRAINT carreras_alumno FOREIGN KEY (id_carrera) REFERENCES carreras (id);
ALTER TABLE asignaturas ADD CONSTRAINT asignaturas_alumnos FOREIGN KEY (id_carrera) REFERENCES carreras (id);

INSERT INTO carreras (id,nombre_carrera,duracion,departamento) VALUES (1,'CIENCIA DE DATOS', '5', 'SISTEMAS');
INSERT INTO carreras (id,nombre_carrera,duracion, departamento) VALUES (2,'ANALISIS DE DATOS', '3', 'SISTEMAS');
INSERT INTO carreras (id,nombre_carrera,duracion, departamento) VALUES (3,'DISEÑO WEB', '3', 'ARTES Y DISEÑO');

INSERT INTO alumnos SET id = 101, nombre="Juan", apellido="Soto", edad = 25, id_carrera = 1;

INSERT INTO alumnos SET id = 102, nombre = "Gabriela", apellido = "Ruiz", edad = 35 , id_carrera = 2;
INSERT INTO alumnos SET id = 103, nombre = "Diego", apellido = "Lopez", edad = 29 , id_carrera = 3;
INSERT INTO alumnos SET id = 104, nombre = "Mariela", apellido = "Puertas", edad = 19 , id_carrera = 1;

UPDATE alumnos SET nombre='Juan Jose' WHERE id=101;

UPDATE asignaturas SET nombre = 'BASE DE DATOS I', creditos = 12 where id = 3;

DELETE FROM alumnos where id = 103;

DELETE FROM asignaturas WHERE id_carrera = 1 AND creditos = 8;

select * from carreras where duracion <> 5;
select * from carreras where duracion = 5;
select * from asignaturas where creditos = 12;
select nombre, apellido edad from alumnos where edad >= 25;
select nombre,creditos from asignaturas where creditos <=8;

select nombre, apellido edad from alumnos where nombre <> 'diego';

use gestionacademica;

select * from asignaturas where creditos != 8;
select * from alumnos where id_carrera = 3;
SELECT * FROM asignaturas WHERE creditos > 5;
SELECT * FROM alumnos WHERE edad < 21;
SELECT * FROM carreras WHERE departamento = 'SISTEMAS';
SELECT * FROM asignaturas WHERE id_carrera = 1 AND creditos >= 8;
SELECT * FROM alumnos WHERE apellido = 'Lopez';
SELECT * FROM carreras WHERE duracion = 5 OR departamento = 'ARTES Y DISEÑO';

select * from asignaturas where creditos != 8;
