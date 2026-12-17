-- Test de lecture sale avec deux sessions

-- SESSION A : modification non validee

USE banque_lab7;

START TRANSACTION;

UPDATE comptes
SET solde = solde + 1000
WHERE id = 1;

SELECT * FROM comptes WHERE id = 1;

-- Executer la partie SESSION B avant le ROLLBACK

ROLLBACK;

-- SESSION B : lecture des donnees non validees

USE banque_lab7;

SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

START TRANSACTION;

SELECT * FROM comptes WHERE id = 1;

-- Apres le ROLLBACK de la session A

SELECT * FROM comptes WHERE id = 1;

COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;