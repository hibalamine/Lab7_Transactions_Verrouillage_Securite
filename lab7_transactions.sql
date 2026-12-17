USE banque_lab7;

-- Affichage des soldes avant le virement
SELECT * FROM comptes;

-- Transaction validee : virement de 500 DH
-- Du compte de Sara vers celui de Youssef

START TRANSACTION;

UPDATE comptes
SET solde = solde - 500
WHERE id = 1;

UPDATE comptes
SET solde = solde + 500
WHERE id = 2;

INSERT INTO virements
(compte_source, compte_destination, montant)
VALUES (1, 2, 500);

COMMIT;

-- Verification apres validation
SELECT * FROM comptes;
SELECT * FROM virements;

-- Transaction annulee : virement de 300 DH

START TRANSACTION;

UPDATE comptes
SET solde = solde - 300
WHERE id = 3;

UPDATE comptes
SET solde = solde + 300
WHERE id = 4;

INSERT INTO virements
(compte_source, compte_destination, montant)
VALUES (3, 4, 300);

-- Affichage avant annulation
SELECT * FROM comptes;

ROLLBACK;

-- Verification apres annulation
SELECT * FROM comptes;
SELECT * FROM virements;

-- Verification du total des soldes
SELECT SUM(solde) AS total_soldes
FROM comptes;