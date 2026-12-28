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
| lab7_savepoints.sql | Annulation partielle des transactions |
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


## Résultats et captures d’écran

### 1. Données initiales

#### 02 donnees clients

![02 donnees clients](screenshots/02_donnees_clients.png)

#### 03 comptes bancaires

![03 comptes bancaires](screenshots/03_comptes_bancaires.png)

#### 04 produits stock

![04 produits stock](screenshots/04_produits_stock.png)

#### 05 commandes

![05 commandes](screenshots/05_commandes.png)

#### 06 virements

![06 virements](screenshots/06_virements.png)


### 2. COMMIT et ROLLBACK

#### 07 soldes avant commit

![07 soldes avant commit](screenshots/07_soldes_avant_commit.png)

#### 08 transaction commit

![08 transaction commit](screenshots/08_transaction_commit.png)

#### 09 soldes apres commit

![09 soldes apres commit](screenshots/09_soldes_apres_commit.png)

#### 10 verification virement commit

![10 verification virement commit](screenshots/10_verification_virement_commit.png)

#### 11 soldes avant rollback

![11 soldes avant rollback](screenshots/11_soldes_avant_rollback.png)

#### 12 transaction avant annulation

![12 transaction avant annulation](screenshots/12_transaction_avant_annulation.png)

#### 13 soldes apres rollback

![13 soldes apres rollback](screenshots/13_soldes_apres_rollback.png)

#### 14 verification virement rollback

![14 verification virement rollback](screenshots/14_verification_virement_rollback.png)

#### 15 verification total soldes

![15 verification total soldes](screenshots/15_verification_total_soldes.png)


### 3. Propriétés ACID

#### 16 atomicite avant

![16 atomicite avant](screenshots/16_atomicite_avant.png)

#### 17 atomicite transaction

![17 atomicite transaction](screenshots/17_atomicite_transaction.png)

#### 18 atomicite rollback

![18 atomicite rollback](screenshots/18_atomicite_rollback.png)

#### 19 coherence avant

![19 coherence avant](screenshots/19_coherence_avant.png)

#### 20 coherence transaction

![20 coherence transaction](screenshots/20_coherence_transaction.png)

#### 21 coherence apres

![21 coherence apres](screenshots/21_coherence_apres.png)

#### 22 acid isolation

![22 acid isolation](screenshots/22_acid_isolation.png)

#### 23 acid durabilite

![23 acid durabilite](screenshots/23_acid_durabilite.png)


### 4. SAVEPOINT

#### 24 savepoint avant

![24 savepoint avant](screenshots/24_savepoint_avant.png)

#### 25 creation savepoint

![25 creation savepoint](screenshots/25_creation_savepoint.png)

#### 26 savepoint deuxieme virement

![26 savepoint deuxieme virement](screenshots/26_savepoint_deuxieme_virement.png)

#### 27 rollback to savepoint

![27 rollback to savepoint](screenshots/27_rollback_to_savepoint.png)

#### 28 savepoint commit

![28 savepoint commit](screenshots/28_savepoint_commit.png)

#### 29 savepoint verification finale

![29 savepoint verification finale](screenshots/29_savepoint_verification_finale.png)


### 5. Niveaux d'isolation

#### 30 isolation initiale

![30 isolation initiale](screenshots/30_isolation_initiale.png)

#### 31 read uncommitted

![31 read uncommitted](screenshots/31_read_uncommitted.png)

#### 32 read committed

![32 read committed](screenshots/32_read_committed.png)

#### 33 repeatable read

![33 repeatable read](screenshots/33_repeatable_read.png)

#### 34 serializable

![34 serializable](screenshots/34_serializable.png)

#### 35 isolation par defaut

![35 isolation par defaut](screenshots/35_isolation_par_defaut.png)


### 6. Dirty Read

#### 36 dirty read solde initial

![36 dirty read solde initial](screenshots/36_dirty_read_solde_initial.png)

#### 37 dirty read modification non validee

![37 dirty read modification non validee](screenshots/37_dirty_read_modification_non_validee.png)

#### 38 dirty read lecture sale

![38 dirty read lecture sale](screenshots/38_dirty_read_lecture_sale.png)

#### 39 dirty read rollback

![39 dirty read rollback](screenshots/39_dirty_read_rollback.png)

#### 40 dirty read apres rollback

![40 dirty read apres rollback](screenshots/40_dirty_read_apres_rollback.png)

#### 41 dirty read restauration isolation

![41 dirty read restauration isolation](screenshots/41_dirty_read_restauration_isolation.png)


### 7. Non-Repeatable Read

#### 42 non repeatable premiere lecture

![42 non repeatable premiere lecture](screenshots/42_non_repeatable_premiere_lecture.png)

#### 43 non repeatable modification commit

![43 non repeatable modification commit](screenshots/43_non_repeatable_modification_commit.png)

#### 44 non repeatable deuxieme lecture

![44 non repeatable deuxieme lecture](screenshots/44_non_repeatable_deuxieme_lecture.png)

#### 45 non repeatable restauration isolation

![45 non repeatable restauration isolation](screenshots/45_non_repeatable_restauration_isolation.png)

#### 46 non repeatable restauration solde

![46 non repeatable restauration solde](screenshots/46_non_repeatable_restauration_solde.png)


### 8. Phantom Read

#### 47 phantom read premiere lecture

![47 phantom read premiere lecture](screenshots/47_phantom_read_premiere_lecture.png)

#### 48 phantom read insertion commit

![48 phantom read insertion commit](screenshots/48_phantom_read_insertion_commit.png)

#### 49 phantom read deuxieme lecture

![49 phantom read deuxieme lecture](screenshots/49_phantom_read_deuxieme_lecture.png)

#### 50 phantom read restauration isolation

![50 phantom read restauration isolation](screenshots/50_phantom_read_restauration_isolation.png)

#### 51 phantom read nettoyage

![51 phantom read nettoyage](screenshots/51_phantom_read_nettoyage.png)


### 9. Verrouillage

#### 52 shared lock session A

![52 shared lock session A](screenshots/52_shared_lock_session_A.png)

#### 53 shared lock lecture autorisee

![53 shared lock lecture autorisee](screenshots/53_shared_lock_lecture_autorisee.png)

#### 54 shared lock update bloque

![54 shared lock update bloque](screenshots/54_shared_lock_update_bloque.png)

#### 57 shared lock restauration solde

![57 shared lock restauration solde](screenshots/57_shared_lock_restauration_solde.png)

#### 58 exclusive lock session A

![58 exclusive lock session A](screenshots/58_exclusive_lock_session_A.png)

#### 59 exclusive lock session B bloquee

![59 exclusive lock session B bloquee](screenshots/59_exclusive_lock_session_B_bloquee.png)

#### 60 exclusive lock liberation

![60 exclusive lock liberation](screenshots/60_exclusive_lock_liberation.png)

#### 62 verrouillage verification finale

![62 verrouillage verification finale](screenshots/62_verrouillage_verification_finale.png)


### 10. Deadlocks

#### 63 deadlock session A compte1

![63 deadlock session A compte1](screenshots/63_deadlock_session_A_compte1.png)

#### 64 deadlock session B compte2

![64 deadlock session B compte2](screenshots/64_deadlock_session_B_compte2.png)

#### 65 deadlock session A attente

![65 deadlock session A attente](screenshots/65_deadlock_session_A_attente.png)

#### 67 deadlock rollback session A

![67 deadlock rollback session A](screenshots/67_deadlock_rollback_session_A.png)

#### 68 deadlock rollback session B

![68 deadlock rollback session B](screenshots/68_deadlock_rollback_session_B.png)

#### 69 deadlock diagnostic innodb

![69 deadlock diagnostic innodb](screenshots/69_deadlock_diagnostic_innodb.png)

#### 70 deadlock prevention

![70 deadlock prevention](screenshots/70_deadlock_prevention.png)

#### 71 deadlock verification finale

![71 deadlock verification finale](screenshots/71_deadlock_verification_finale.png)


### 11. Gestion des erreurs

#### 72 creation procedure virement

![72 creation procedure virement](screenshots/72_creation_procedure_virement.png)

#### 73 verification procedure

![73 verification procedure](screenshots/73_verification_procedure.png)

#### 74 procedure soldes avant

![74 procedure soldes avant](screenshots/74_procedure_soldes_avant.png)

#### 75 procedure virement reussi

![75 procedure virement reussi](screenshots/75_procedure_virement_reussi.png)

#### 76 procedure verification virement

![76 procedure verification virement](screenshots/76_procedure_verification_virement.png)

#### 77 erreur solde insuffisant

![77 erreur solde insuffisant](screenshots/77_erreur_solde_insuffisant.png)


## Conclusion

Ce TP illustre la gestion des transactions, de la concurrence et de l’intégrité des données sous MySQL 8.0.
