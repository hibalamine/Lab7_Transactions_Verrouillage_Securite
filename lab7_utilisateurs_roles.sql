USE banque_lab7;

-- Creation des utilisateurs de test
-- MySQL genere automatiquement les mots de passe

CREATE USER IF NOT EXISTS 'admin_banque'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

CREATE USER IF NOT EXISTS 'agent_banque'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

CREATE USER IF NOT EXISTS 'lecteur_banque'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

-- Creation des roles

CREATE ROLE IF NOT EXISTS 'role_admin_banque';

CREATE ROLE IF NOT EXISTS 'role_agent_banque';

CREATE ROLE IF NOT EXISTS 'role_lecteur_banque';

-- Attribution des roles aux utilisateurs

GRANT 'role_admin_banque'
TO 'admin_banque'@'localhost';

GRANT 'role_agent_banque'
TO 'agent_banque'@'localhost';

GRANT 'role_lecteur_banque'
TO 'lecteur_banque'@'localhost';

-- Activation des roles par defaut

SET DEFAULT ROLE 'role_admin_banque'
TO 'admin_banque'@'localhost';

SET DEFAULT ROLE 'role_agent_banque'
TO 'agent_banque'@'localhost';

SET DEFAULT ROLE 'role_lecteur_banque'
TO 'lecteur_banque'@'localhost';

-- Verification des utilisateurs et des roles

SELECT User, Host, account_locked
FROM mysql.user
WHERE User IN (
    'admin_banque',
    'agent_banque',
    'lecteur_banque',
    'role_admin_banque',
    'role_agent_banque',
    'role_lecteur_banque'
);

-- Verification des roles attribues

SHOW GRANTS FOR 'admin_banque'@'localhost';

SHOW GRANTS FOR 'agent_banque'@'localhost';

SHOW GRANTS FOR 'lecteur_banque'@'localhost';