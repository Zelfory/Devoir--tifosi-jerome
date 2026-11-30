-- Création de la BDD
DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Création Admin 'tifosi'

DROP USER IF EXISTS 'tifosi'@'localhost';
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'Tifosi_Admin';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;


USE tifosi;

-- 3. Création des tables 
CREATE TABLE marque (
  id_marque INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom_marque VARCHAR(100) NOT NULL,
  CONSTRAINT uq_marque_nom UNIQUE (nom_marque),
  CONSTRAINT chk_marque_nom_non_vide CHECK (CHAR_LENGTH(TRIM(nom_marque)) > 0)
) ENGINE=InnoDB;

CREATE TABLE boisson (
  id_boisson INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom_boisson VARCHAR(100) NOT NULL,
  id_marque INT UNSIGNED NOT NULL,
  CONSTRAINT uq_boisson_nom UNIQUE (nom_boisson),
  CONSTRAINT chk_boisson_nom_non_vide CHECK (CHAR_LENGTH(TRIM(nom_boisson)) > 0),
  CONSTRAINT fk_boisson_marque FOREIGN KEY (id_marque)
    REFERENCES marque (id_marque)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE ingredient (
  id_ingredient INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom_ingredient VARCHAR(100) NOT NULL,
  CONSTRAINT uq_ingredient_nom UNIQUE (nom_ingredient),
  CONSTRAINT chk_ingredient_nom_non_vide CHECK (CHAR_LENGTH(TRIM(nom_ingredient)) > 0)
) ENGINE=InnoDB;

CREATE TABLE focaccia (
  id_focaccia INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom_focaccia VARCHAR(100) NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  CONSTRAINT uq_focaccia_nom UNIQUE (nom_focaccia),
  CONSTRAINT chk_focaccia_nom_non_vide CHECK (CHAR_LENGTH(TRIM(nom_focaccia)) > 0),
  CONSTRAINT chk_focaccia_prix_positif CHECK (prix > 0)
) ENGINE=InnoDB;

CREATE TABLE focaccia_ingredient (
  id_focaccia INT UNSIGNED NOT NULL,
  id_ingredient INT UNSIGNED NOT NULL,
  quantite INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_focaccia, id_ingredient),
  CONSTRAINT chk_fi_quantite_positive CHECK (quantite > 0),
  CONSTRAINT fk_fi_focaccia FOREIGN KEY (id_focaccia)
    REFERENCES focaccia (id_focaccia)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_fi_ingredient FOREIGN KEY (id_ingredient)
    REFERENCES ingredient (id_ingredient)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;