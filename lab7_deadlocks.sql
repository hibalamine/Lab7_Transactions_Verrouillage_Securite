-- Simulation d'un deadlock
-- Executer les blocs dans deux sessions distinctes

-- Etape 1 : SESSION A
USE banque_lab7;

START TRANSACTION;

SELECT * FROM comptes
WHERE id = 1
FOR UPDATE;

-- Etape 2 : SESSION B
USE banque_lab7;

START TRANSACTION;

SELECT * FROM comptes
WHERE id = 2
FOR UPDATE;

-- Etape 3 : SESSION A
SELECT * FROM comptes
WHERE id = 2
FOR UPDATE;

-- Etape 4 : SESSION B
SELECT * FROM comptes
WHERE id = 1
FOR UPDATE;

-- Etape 5 : dans les deux sessions
ROLLBACK;

-- Prevention des deadlocks
-- Verrouiller les comptes dans le meme ordre

START TRANSACTION;

SELECT * FROM comptes
WHERE id = 1
FOR UPDATE;

SELECT * FROM comptes
WHERE id = 2
FOR UPDATE;

COMMIT;