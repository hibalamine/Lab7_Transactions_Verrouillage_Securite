-- Test de lecture non reproductible
-- Executer les blocs dans deux sessions distinctes

-- Etape 1 : SESSION A
USE banque_lab7;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT solde FROM comptes WHERE id = 1;

-- Etape 2 : SESSION B
USE banque_lab7;

START TRANSACTION;

UPDATE comptes
SET solde = solde + 500
WHERE id = 1;

COMMIT;

-- Etape 3 : SESSION A
SELECT solde FROM comptes WHERE id = 1;

COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Etape 4 : SESSION B
-- Restauration du solde initial apres le test

UPDATE comptes
SET solde = solde - 500
WHERE id = 1;