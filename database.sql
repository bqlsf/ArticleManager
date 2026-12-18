-- Active: 1797336156560@@127.0.0.1@3306@articlebase
CREATE DATABASE catalogue_articles;
SHOW DATABASES;
USE catalogue_articles;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(5000)
);
SHOW TABLES;
CREATE TABLE articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reference VARCHAR(50) NOT NULL UNIQUE,
    nom VARCHAR(150) NOT NULL,
    description VARCHAR(5000),
    prix DECIMAL(10,2) NOT NULL CHECK (prix >= 0),
    quantite INT NOT NULL CHECK (quantite >= 0),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    categorie_id INT NOT NULL,
   FOREIGN KEY (categorie_id) REFERENCES categories(id)
);
SHOW TABLES;
INSERT INTO categories (nom, description) VALUES
('Informatique', 'Ordinateurs et matériel informatique'),
('Bureau', 'Fournitures de bureau'),
('Téléphone', 'Téléphones et smartphones'),
('Accessoires', 'Accessoires électroniques'),
('Mobilier', 'Mobilier de bureau');

SELECT * FROM categories;
INSERT INTO articles
(reference, nom, description, prix, quantite, categorie_id)
VALUES
('ART001', 'PC HP', 'Ordinateur portable HP', 4500, 10, 1),
('ART002', 'PC Dell', 'Ordinateur portable Dell', 5200, 5, 1),
('ART003', 'Ecran Samsung', 'Ecran 24 pouces', 1800, 8, 1),
('ART004', 'Imprimante HP', 'Imprimante laser', 2200, 0, 1),
('ART005', 'Disque dur', 'Disque dur externe', 650, 15, 1),
('ART006', 'Stylo bleu', 'Stylo à bille', 5, 100, 2),
('ART007', 'Cahier', 'Cahier 100 pages', 15, 50, 2),
('ART008', 'Classeur', 'Classeur de bureau', 25, 30, 2),
('ART009', 'Ramette papier', 'Papier A4', 55, 20, 2),
('ART010', 'Agrafeuse', 'Agrafeuse de bureau', 45, 12, 2),
('ART011', 'iPhone', 'Smartphone Apple', 9000, 3, 3),
('ART012', 'Samsung S', 'Smartphone Samsung', 7500, 0, 3),
('ART013', 'Redmi', 'Smartphone Xiaomi', 2200, 12, 3),
('ART014', 'Nokia', 'Téléphone classique', 400, 0, 3),
('ART015', 'Huawei', 'Smartphone Huawei', 1800, 7, 3),
('ART016', 'Souris', 'Souris sans fil', 120, 25, 4),
('ART017', 'Clavier', 'Clavier mécanique', 350, 10, 4),
('ART018', 'Casque', 'Casque audio', 280, 0, 4),
('ART019', 'Webcam', 'Webcam HD', 450, 6, 4),
('ART020', 'Tapis souris', 'Tapis de souris', 35, 40, 4);
SELECT * FROM articles;

-- Gestion des catégories (CRUD)
INSERT INTO categories (nom, description)
VALUES ('Gaming', 'Produits gaming');
SELECT * FROM categories
WHERE id = 1;
SELECT * FROM categories;
UPDATE categories
SET nom = 'Informatique Pro',
    description = 'Matériel professionnel'
WHERE id = 1;
SELECT * FROM categories;
DELETE FROM categories
WHERE id = 6;
SELECT * FROM categories;

-- Gestion des articles (CRUD)
INSERT INTO articles
(reference, nom, description, prix, quantite, categorie_id)
VALUES
('ART021', 'Souris Gamer', 'Souris gaming RGB', 250, 15, 4);
SELECT * FROM articles;

SELECT * FROM articles
WHERE id = 1;

UPDATE articles
SET nom = 'PC HP Pavilion',quantite= 20
WHERE id = 1;

UPDATE articles
SET categorie_id = 4
WHERE id = 1;

DELETE FROM articles
WHERE id = 21;

SELECT * FROM articles;