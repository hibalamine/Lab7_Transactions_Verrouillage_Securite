USE banque_lab7;

-- 1. Audit des utilisateurs

SELECT User, Host, account_locked, password_expired
FROM mysql.user
WHERE User IN (
    'admin_banque',
    'agent_banque',
    'lecteur_banque'
);

-- 2. Audit des roles attribues

SELECT FROM_USER AS role_attribue,
       TO_USER AS utilisateur
FROM mysql.role_edges
WHERE TO_USER IN (
    'admin_banque',
    'agent_banque',
    'lecteur_banque'
);

-- 3. Audit des privileges

SHOW GRANTS FOR 'role_admin_banque';

SHOW GRANTS FOR 'role_agent_banque';

SHOW GRANTS FOR 'role_lecteur_banque';

-- 4. Privileges au niveau de la base

SELECT GRANTEE, TABLE_SCHEMA, PRIVILEGE_TYPE
FROM information_schema.SCHEMA_PRIVILEGES
WHERE TABLE_SCHEMA = 'banque_lab7';

-- 5. Privileges au niveau des tables

SELECT GRANTEE, TABLE_NAME, PRIVILEGE_TYPE
FROM information_schema.TABLE_PRIVILEGES
WHERE TABLE_SCHEMA = 'banque_lab7';

-- 6. Verification des connexions

SELECT USER() AS utilisateur_connecte,
       CURRENT_USER() AS compte_authentifie,
       CURRENT_ROLE() AS role_actif;

-- 7. Verrouillage temporaire d'un compte

ALTER USER 'lecteur_banque'@'localhost'
ACCOUNT LOCK;

SELECT User, Host, account_locked
FROM mysql.user
WHERE User = 'lecteur_banque';

-- 8. Deverrouillage du compte

ALTER USER 'lecteur_banque'@'localhost'
ACCOUNT UNLOCK;

SELECT User, Host, account_locked
FROM mysql.user
WHERE User = 'lecteur_banque';

-- 9. Verification des parametres de securite

SHOW VARIABLES LIKE 'require_secure_transport';

SHOW VARIABLES LIKE 'validate_password%';

-- 10. Verification de l'integrite des donnees

SELECT SUM(solde) AS total_soldes
FROM comptes;

SELECT COUNT(*) AS comptes_invalides
FROM comptes
WHERE solde < 0;

SELECT COUNT(*) AS stocks_invalides
FROM stock
WHERE quantite < 0;

-- 11. Consultation de l'historique des virements

SELECT v.id,
       c1.nom AS expediteur,
       c2.nom AS destinataire,
       v.montant,
       v.date_virement
FROM virements v
JOIN comptes a ON v.compte_source = a.id
JOIN comptes b ON v.compte_destination = b.id
JOIN clients c1 ON a.id_client = c1.id
JOIN clients c2 ON b.id_client = c2.id
ORDER BY v.date_virement DESC;