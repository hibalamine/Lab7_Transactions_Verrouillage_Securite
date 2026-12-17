# Lab7 - Transactions, verrouillage et sécurité

## Présentation

Ce TP porte sur la gestion des transactions, la concurrence et la sécurité des bases de données avec MySQL 8.0.

J'ai utilisé une base de données appelée `banque_lab7`, contenant des clients, des comptes bancaires, des virements, des produits, des stocks et des commandes.

## Objectifs

- Comprendre les transactions et les propriétés ACID.
- Utiliser COMMIT, ROLLBACK et SAVEPOINT.
- Manipuler les différents niveaux d'isolation.
- Étudier les anomalies de lecture.
- Comprendre les mécanismes de verrouillage.
- Simuler et prévenir les deadlocks.
- Gérer les utilisateurs, les rôles et les privilèges.
- Vérifier la sécurité et l'intégrité des données.

## Environnement de travail

- MySQL Server 8.0
- MySQL Shell
- Visual Studio Code
- Git et GitHub
- Windows
- Moteur de stockage InnoDB

## Structure de la base de données

| Table | Description |
|---|---|
| clients | Informations des clients |
| comptes | Comptes et soldes bancaires |
| virements | Historique des virements |
| produits | Informations des produits |
| stock | Quantités disponibles |
| commandes | Commandes des clients |

## Organisation des fichiers

| Fichier | Description |
|---|---|
| lab7_donnees.sql | Création de la base et insertion des données |
| lab7_transactions.sql | Transactions, COMMIT et ROLLBACK |
| lab7_acid.sql | Illustration des propriétés ACID |
| lab7_savepoint.sql | Annulation partielle des transactions |
| lab7_isolation.sql | Niveaux d'isolation |
| lab7_dirty_read.sql | Lecture sale |
| lab7_non_repeatable_read.sql | Lecture non reproductible |
| lab7_phantom_read.sql | Lecture fantôme |
| lab7_verrouillage.sql | Verrous partagés et exclusifs |
| lab7_deadlocks.sql | Simulation et prévention des deadlocks |
| lab7_gestion_erreurs.sql | Procédure de virement sécurisé |
| lab7_utilisateurs_roles.sql | Création des utilisateurs et des rôles |
| lab7_grant_revoke.sql | Attribution et suppression des privilèges |
| lab7_audit_securite.sql | Audit et vérification de la sécurité |
| lab7_export.sql | Exportation de la base de données |

## Transactions et concurrence

