USE banque_lab7;

-- 1. Verrou partage (Shared Lock)
-- SESSION A

START TRANSACTION;

SELECT * FROM comptes
WHERE id = 1
FOR SHARE;

-- SESSION B : lecture autorisee

SELECT * FROM comptes WHERE id = 1;

-- SESSION B : modification bloquee

UPDATE comptes
SET solde = solde + 200
WHERE id = 1;

-- SESSION A : liberation du verrou

COMMIT;

-- SESSION B : restauration du solde

UPDATE comptes
SET solde = solde - 200
WHERE id = 1;

-- 2. Verrou exclusif (Exclusive Lock)
-- SESSION A

START TRANSACTION;

SELECT * FROM comptes
WHERE id = 2
FOR UPDATE;

-- SESSION B : demande de verrou exclusif

START TRANSACTION;

SELECT * FROM comptes
WHERE id = 2
FOR UPDATE;

-- SESSION A : liberation du verrou

COMMIT;

-- SESSION B : fin de la transaction

COMMIT;