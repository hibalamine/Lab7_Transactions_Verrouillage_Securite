-- Lab7 : Transactions, verrouillage et securite
-- Heba Lamine

CREATE DATABASE IF NOT EXISTS banque_lab7;
USE banque_lab7;

-- Table des clients
CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    ville VARCHAR(50),
    dernier_achat DATETIME
) ENGINE=InnoDB;

-- Table des comptes bancaires
CREATE TABLE comptes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_client INT NOT NULL,
    solde DECIMAL(12,2) NOT NULL,
    CHECK (solde >= 0),
    FOREIGN KEY (id_client) REFERENCES clients(id)
) ENGINE=InnoDB;

-- Table des virements
CREATE TABLE virements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    compte_source INT NOT NULL,
    compte_destination INT NOT NULL,
    montant DECIMAL(12,2) NOT NULL,
    date_virement DATETIME DEFAULT CURRENT_TIMESTAMP,
    CHECK (montant > 0),
    CHECK (compte_source <> compte_destination),
    FOREIGN KEY (compte_source) REFERENCES comptes(id),
    FOREIGN KEY (compte_destination) REFERENCES comptes(id)
) ENGINE=InnoDB;

-- Table des produits
CREATE TABLE produits (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix DECIMAL(10,2) NOT NULL,
    CHECK (prix > 0)
) ENGINE=InnoDB;

-- Table du stock
CREATE TABLE stock (
    id_produit INT PRIMARY KEY,
    quantite INT NOT NULL,
    CHECK (quantite >= 0),
    FOREIGN KEY (id_produit) REFERENCES produits(id)
) ENGINE=InnoDB;

-- Table des commandes
CREATE TABLE commandes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_client INT NOT NULL,
    id_produit INT NOT NULL,
    quantite INT NOT NULL DEFAULT 1,
    montant DECIMAL(10,2) NOT NULL,
    date_commande DATETIME DEFAULT CURRENT_TIMESTAMP,
    CHECK (quantite > 0),
    CHECK (montant > 0),
    FOREIGN KEY (id_client) REFERENCES clients(id),
    FOREIGN KEY (id_produit) REFERENCES produits(id)
) ENGINE=InnoDB;

-- Insertion des clients
INSERT INTO clients (nom, email, ville) VALUES
('Sara El Amrani', 'sara@example.com', 'Marrakech'),
('Youssef Benali', 'youssef@example.com', 'Rabat'),
('Imane Alaoui', 'imane@example.com', 'Casablanca'),
('Hamza Idrissi', 'hamza@example.com', 'Agadir'),
('Nour Berrada', 'nour@example.com', 'Fes'),
('Anas Tahiri', 'anas@example.com', 'Tanger');

-- Insertion des comptes
INSERT INTO comptes (id_client, solde) VALUES
(1, 5000.00),
(2, 3200.00),
(3, 7500.00),
(4, 1800.00),
(5, 4200.00),
(6, 6000.00);

-- Insertion des produits
INSERT INTO produits (nom, prix) VALUES
('Clavier mecanique', 350.00),
('Souris sans fil', 150.00),
('Casque audio', 450.00),
('Disque SSD', 650.00),
('Ecran 24 pouces', 1400.00);

-- Quantites disponibles
INSERT INTO stock (id_produit, quantite) VALUES
(1, 20),
(2, 35),
(3, 15),
(4, 10),
(5, 8);

-- Insertion des commandes
INSERT INTO commandes
(id_client, id_produit, quantite, montant, date_commande)
VALUES
(1, 1, 1, 350.00, '2026-12-01'),
(2, 2, 2, 300.00, '2026-12-03'),
(3, 3, 1, 450.00, '2026-12-05'),
(4, 4, 1, 650.00, '2026-12-07'),
(5, 5, 1, 1400.00, '2026-12-10'),
(1, 2, 1, 150.00, '2026-12-12'),
(6, 3, 2, 900.00, '2026-12-14'),
(3, 1, 2, 700.00, '2026-12-16');

-- Verification des donnees
SHOW TABLES;

SELECT * FROM clients;
SELECT * FROM comptes;
SELECT * FROM produits;
SELECT * FROM stock;
SELECT * FROM commandes;

SELECT SUM(solde) AS total_soldes FROM comptes;