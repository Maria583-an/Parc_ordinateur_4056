
CREATE DATABASE "ordinateurexam";
sudo -u postgres psql
\c ordinateurexam;

CREATE TABLE marque(
    id_marque SERIAL PRIMARY KEY,
    libelle VARCHAR(100)
);

INSERT INTO marque(libelle)VALUES('ASUS');
INSERT INTO marque(libelle)VALUES('ACER');
INSERT INTO marque(libelle)VALUES('LENOVO');
INSERT INTO marque(libelle)VALUES('TOSHIBA');
INSERT INTO marque(libelle)VALUES('FUJITSU');
INSERT INTO marque(libelle)VALUES('DELL');

CREATE TABLE modele(
    id_modele SERIAL PRIMARY KEY,
    id_marque INT,
    libelle VARCHAR(100),
    CONSTRAINT fk_marque FOREIGN KEY (id_marque) REFERENCES marque(id_marque) ON DELETE CASCADE
);

INSERT INTO modele(id_marque,libelle)VALUES(1,'test');
INSERT INTO modele(id_marque,libelle)VALUES(4,'test1');
INSERT INTO modele(id_marque,libelle)VALUES(5,'test2');
INSERT INTO modele(id_marque,libelle)VALUES(6,'test3');
INSERT INTO modele(id_marque,libelle)VALUES(3,'test4');
INSERT INTO modele(id_marque,libelle)VALUES(2,'test5');



CREATE TABLE ordinateur(
    id_ordinateur SERIAL PRIMARY KEY,
    id_modele INT,
    ram INT,
    processeur VARCHAR(100),
    disque_dur INT,
    CONSTRAINT fk_model FOREIGN KEY (id_modele) REFERENCES modele(id_modele) ON DELETE CASCADE
);



CREATE TABLE utilisateur (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    pwd VARCHAR(255) NOT NULL,
    role VARCHAR(255) NOT NULL
);

INSERT INTO utilisateur (login, pwd, role)
VALUES
('admin', 'admin123', 'admin'),
('maria', 'user123', 'user');


CREATE TABLE etat (
    id_etat SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO etat (libelle)
VALUES
('fonctionnel'),
('disfonctionnel');

CREATE TABLE panne (
    id_panne SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO panne (libelle)
VALUES
('Alimentation'),
('Disque dur'),
('Carte mere');

CREATE TABLE ordinateur_etat (
    id_ordinateur_etat SERIAL PRIMARY KEY,
    id_ordinateur INT NOT NULL,
    id_etat INT NOT NULL,
    date_etat DATE NOT NULL,
    observation TEXT,
    id_panne INT,


    CONSTRAINT fk_ordinateur
        FOREIGN KEY (id_ordinateur)
        REFERENCES ordinateur(id_ordinateur)
        ON DELETE CASCADE,

    CONSTRAINT fk_etat
        FOREIGN KEY (id_etat)
        REFERENCES etat(id_etat)
        ON DELETE CASCADE,

    CONSTRAINT fk_panne
        FOREIGN KEY (id_panne)
        REFERENCES panne(id_panne)
        ON DELETE CASCADE
);

INSERT INTO ordinateur_etat (id_ordinateur, id_etat, date_etat, observation, id_panne)
VALUES
(1, 1, '2026-07-01', 'Mise en service', 1),
(1, 2, '2026-07-10', 'Problème de disque dur', 1),
(1, 1, '2026-07-15', 'Disque dur remplacé, ordinateur fonctionnel', 1);

INSERT INTO ordinateur_etat (id_ordinateur, id_etat, date_etat, observation, id_panne)
VALUES
(1, 1, '2026-07-23', 'Mise en service', 2),
(1, 1, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 2),
(1, 1, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 3),
(1, 2, '2026-07-23', 'Problème de disque dur', 1),
(1, 1, '2026-07-23', 'Problème de disque dur', 2),
(1, 1, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 3),
(1, 2, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 3),
(1, 1, '2026-07-15', 'Disque dur remplacé, ordinateur fonctionnel', 1);

--les tables --

CREATE TABLE marque(
    id_marque SERIAL PRIMARY KEY,
    libelle VARCHAR(100)
);

CREATE TABLE modele(
    id_modele SERIAL PRIMARY KEY,
    id_marque INT,
    libelle VARCHAR(100),
    CONSTRAINT fk_marque FOREIGN KEY (id_marque) REFERENCES marque(id_marque) ON DELETE CASCADE
);

CREATE TABLE ordinateur(
    id_ordinateur SERIAL PRIMARY KEY,
    id_modele INT,
    ram INT,
    processeur VARCHAR(100),
    disque_dur INT,
    CONSTRAINT fk_model FOREIGN KEY (id_modele) REFERENCES modele(id_modele) ON DELETE CASCADE
);

CREATE TABLE utilisateur (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    pwd VARCHAR(255) NOT NULL,
    role VARCHAR(255) NOT NULL
);


CREATE TABLE etat (
    id_etat SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE panne (
    id_panne SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE ordinateur_etat (
    id_ordinateur_etat SERIAL PRIMARY KEY,
    id_ordinateur INT NOT NULL,
    id_etat INT NOT NULL,
    date_etat DATE NOT NULL,
    observation TEXT,
    id_panne INT,


    CONSTRAINT fk_ordinateur
        FOREIGN KEY (id_ordinateur)
        REFERENCES ordinateur(id_ordinateur)
        ON DELETE CASCADE,

    CONSTRAINT fk_etat
        FOREIGN KEY (id_etat)
        REFERENCES etat(id_etat)
        ON DELETE CASCADE,

    CONSTRAINT fk_panne
        FOREIGN KEY (id_panne)
        REFERENCES panne(id_panne)
        ON DELETE CASCADE
);

--suppression données--
TRUNCATE TABLE 
    marque,
    modele,
    ordinateur,
    utilisateur,
    etat,
    panne,
    ordinateur_etat
RESTART identity CASCADE;



INSERT INTO ordinateur (id_modele, ram, processeur,disque_dur)
VALUES
('admin', 'admin123', 'admin'),
('maria', 'user123', 'user');

INSERT INTO utilisateur (login, pwd, role)
VALUES
('admin', 'admin123', 'admin'),
('maria', 'user123', 'user');

INSERT INTO ordinateur_etat (id_ordinateur, id_etat, date_etat, observation, id_panne)
VALUES
(1, 1, '2026-07-23', 'Mise en service', 2),
(1, 1, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 2),
(1, 1, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 3),
(1, 2, '2026-07-23', 'Problème de disque dur', 1),
(1, 1, '2026-07-23', 'Problème de disque dur', 2),
(1, 1, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 3),
(1, 2, '2026-07-23', 'Problème de disque dur', 1),
(1, 2, '2026-07-23', 'Problème de disque dur', 3),
(1, 1, '2026-07-15', 'Disque dur remplacé, ordinateur fonctionnel', 1);



INSERT INTO marque(libelle)VALUES('Dell');
INSERT INTO marque(libelle)VALUES('HP');
INSERT INTO marque(libelle)VALUES('Lenovo');
INSERT INTO marque(libelle)VALUES('Acer');

INSERT INTO modele(id_marque,libelle)VALUES(1,'Optiplex');
INSERT INTO modele(id_marque,libelle)VALUES(2,'Prodesk');
INSERT INTO modele(id_marque,libelle)VALUES(3,'ThinkCentre');
INSERT INTO modele(id_marque,libelle)VALUES(2,'ProBook');
INSERT INTO modele(id_marque,libelle)VALUES(1,'Latitude');
INSERT INTO modele(id_marque,libelle)VALUES(1,'Precision');
INSERT INTO modele(id_marque,libelle)VALUES(4,'Veriton');

INSERT INTO ordinateur ( id_modele, ram, processeur, disque_dur)
VALUES
( 1, 16, 'Intel Croe i7', 512),
( 2, 8, 'Intel Croe i7', 256),
( 3, 8, 'Intel Croe i5', 512),
( 4, 16, 'Intel Croe i9', 512),
( 5, 16, 'Intel Croe i5', 512),
( 6, 8, 'Intel Croe i9', 256),
( 3, 16, 'Intel Croe i9', 256),
( 7, 8, 'Intel Croe i7', 256);


INSERT INTO ordinateur_etat (id_ordinateur, id_etat, date_etat, observation, id_panne)
VALUES
(1, 1, '2026-07-21', 'Nety tsara', NULL),
(1, 2, '2026-07-22', 'tsy nandeha tampoka', 3),
(1, 1, '2026-07-23', 'zay vao nety', NULL),
(2, 1, '2026-07-22', 'milamina', NULL),
(2, 2, '2026-07-23', 'tsy nilamina', 1),
(3, 2, '2026-07-21', 'tsy nandeha', 1),
(3, 1, '2026-07-22', 'nandeha', NULL),
(3, 2, '2026-07-23', 'tsy nandeha', 2),
(4, 1, '2026-07-23', 'tsy misy kianina', NULL),
(5, 1, '2026-07-21', 'mandeha tsara', NULL),
(5, 2, '2026-07-23', 'tsy hay heo ahoana', 3),
(6, 2, '2026-07-23', 'tsy mety velone mihitsy', 1),
(7, 1, '2026-07-21', 'nandeha', NULL),
(7, 2, '2026-07-23', 'maty tampoka', 2),
(8, 1, '2026-07-23', 'milamina tsara', NULL);
