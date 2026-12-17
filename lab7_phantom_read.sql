-- Test de lecture fantome
-- Executer les blocs dans deux sessions distinctes

-- Etape 1 : SESSION A
USE banque_lab7;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT COUNT(*) AS nombre_comptes
FROM comptes
WHERE solde > 4000;

-- Etape 2 : SESSION B
USE banque_lab7;

START TRANSACTION;

INSERT INTO comptes (id_client, solde)
VALUES (2, 5500);

SET @compte_test = LAST_INSERT_ID();

COMMIT;

-- Etape 3 : SESSION A
SELECT COUNT(*) AS nombre_comptes
FROM comptes
WHERE solde > 4000;

COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Etape 4 : SESSION B
-- Suppression du compte ajoute pour le test

DELETE FROM comptes
WHERE id = @compte_test;