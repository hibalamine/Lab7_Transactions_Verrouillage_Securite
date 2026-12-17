USE banque_lab7;

-- 1. Attribution des privileges administrateur

GRANT ALL PRIVILEGES
ON banque_lab7.*
TO 'role_admin_banque';

-- 2. Attribution des privileges agent

GRANT SELECT
ON banque_lab7.*
TO 'role_agent_banque';

GRANT EXECUTE
ON PROCEDURE banque_lab7.effectuer_virement
TO 'role_agent_banque';

GRANT INSERT, UPDATE
ON banque_lab7.commandes
TO 'role_agent_banque';

-- 3. Attribution des privileges lecteur

GRANT SELECT
ON banque_lab7.*
TO 'role_lecteur_banque';

-- 4. Verification des privileges

SHOW GRANTS FOR 'role_admin_banque';

SHOW GRANTS FOR 'role_agent_banque';

SHOW GRANTS FOR 'role_lecteur_banque';

-- 5. Attribution temporaire du droit DELETE

GRANT DELETE
ON banque_lab7.commandes
TO 'role_agent_banque';

SHOW GRANTS FOR 'role_agent_banque';

-- 6. Suppression du droit DELETE

REVOKE DELETE
ON banque_lab7.commandes
FROM 'role_agent_banque';

SHOW GRANTS FOR 'role_agent_banque';

-- 7. Verification des privileges effectifs

SHOW GRANTS FOR 'admin_banque'@'localhost'
USING 'role_admin_banque';

SHOW GRANTS FOR 'agent_banque'@'localhost'
USING 'role_agent_banque';

SHOW GRANTS FOR 'lecteur_banque'@'localhost'
USING 'role_lecteur_banque';