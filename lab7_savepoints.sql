USE banque_lab7;

-- Affichage des soldes avant la transaction
SELECT * FROM comptes;

START TRANSACTION;

-- Premier virement
UPDATE comptes
SET solde = solde - 100
WHERE id = 1;

UPDATE comptes
SET solde = solde + 100
WHERE id = 2;

INSERT INTO virements
(compte_source, compte_destination, montant)
VALUES (1, 2, 100);

-- Creation d'un point de sauvegarde
SAVEPOINT sp1;

-- Deuxieme virement
UPDATE comptes
SET solde = solde - 300
WHERE id = 3;

UPDATE comptes
SET solde = solde + 300
WHERE id = 4;

INSERT INTO virements
(compte_source, compte_destination, montant)
VALUES (3, 4, 300);

-- Annulation du deuxieme virement uniquement
ROLLBACK TO SAVEPOINT sp1;

-- Suppression du point de sauvegarde
RELEASE SAVEPOINT sp1;

-- Validation du premier virement
COMMIT;

-- Verification des resultats
SELECT * FROM comptes;
SELECT * FROM virements;