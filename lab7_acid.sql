USE banque_lab7;

-- 1. Atomicite : toutes les operations ou aucune

START TRANSACTION;

UPDATE comptes
SET solde = solde - 200
WHERE id = 1;

UPDATE comptes
SET solde = solde + 200
WHERE id = 2;

ROLLBACK;

SELECT * FROM comptes;

-- 2. Coherence : conservation du total des soldes

SELECT SUM(solde) AS total_avant
FROM comptes;

START TRANSACTION;

UPDATE comptes
SET solde = solde - 150
WHERE id = 3;

UPDATE comptes
SET solde = solde + 150
WHERE id = 4;

INSERT INTO virements
(compte_source, compte_destination, montant)
VALUES (3, 4, 150);

COMMIT;

SELECT SUM(solde) AS total_apres
FROM comptes;

-- 3. Isolation : consultation du niveau actuel

SELECT @@transaction_isolation AS niveau_isolation;

-- 4. Durabilite : verification des donnees validees

SELECT * FROM comptes;

SELECT * FROM virements;