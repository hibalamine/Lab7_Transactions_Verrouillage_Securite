-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: banque_lab7
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `banque_lab7`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `banque_lab7` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `banque_lab7`;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `ville` varchar(50) DEFAULT NULL,
  `dernier_achat` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'Sara El Amrani','sara@example.com','Marrakech',NULL),(2,'Youssef Benali','youssef@example.com','Rabat',NULL),(3,'Imane Alaoui','imane@example.com','Casablanca',NULL),(4,'Hamza Idrissi','hamza@example.com','Agadir',NULL),(5,'Nour Berrada','nour@example.com','Fes',NULL),(6,'Anas Tahiri','anas@example.com','Tanger',NULL);
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commandes`
--

DROP TABLE IF EXISTS `commandes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commandes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_client` int NOT NULL,
  `id_produit` int NOT NULL,
  `quantite` int NOT NULL DEFAULT '1',
  `montant` decimal(10,2) NOT NULL,
  `date_commande` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `id_client` (`id_client`),
  KEY `id_produit` (`id_produit`),
  CONSTRAINT `commandes_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `clients` (`id`),
  CONSTRAINT `commandes_ibfk_2` FOREIGN KEY (`id_produit`) REFERENCES `produits` (`id`),
  CONSTRAINT `commandes_chk_1` CHECK ((`quantite` > 0)),
  CONSTRAINT `commandes_chk_2` CHECK ((`montant` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commandes`
--

LOCK TABLES `commandes` WRITE;
/*!40000 ALTER TABLE `commandes` DISABLE KEYS */;
INSERT INTO `commandes` VALUES (1,1,1,1,350.00,'2026-12-01 00:00:00'),(2,2,2,2,300.00,'2026-12-03 00:00:00'),(3,3,3,1,450.00,'2026-12-05 00:00:00'),(4,4,4,1,650.00,'2026-12-07 00:00:00'),(5,5,5,1,1400.00,'2026-12-10 00:00:00'),(6,1,2,1,150.00,'2026-12-12 00:00:00'),(7,6,3,2,900.00,'2026-12-14 00:00:00'),(8,3,1,2,700.00,'2026-12-16 00:00:00');
/*!40000 ALTER TABLE `commandes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comptes`
--

DROP TABLE IF EXISTS `comptes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comptes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_client` int NOT NULL,
  `solde` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_client` (`id_client`),
  CONSTRAINT `comptes_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `clients` (`id`),
  CONSTRAINT `comptes_chk_1` CHECK ((`solde` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comptes`
--

LOCK TABLES `comptes` WRITE;
/*!40000 ALTER TABLE `comptes` DISABLE KEYS */;
INSERT INTO `comptes` VALUES (1,1,5050.00),(2,2,3950.00),(3,3,7350.00),(4,4,1950.00),(5,5,4200.00),(6,6,6000.00);
/*!40000 ALTER TABLE `comptes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produits`
--

DROP TABLE IF EXISTS `produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produits` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `produits_chk_1` CHECK ((`prix` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produits`
--

LOCK TABLES `produits` WRITE;
/*!40000 ALTER TABLE `produits` DISABLE KEYS */;
INSERT INTO `produits` VALUES (1,'Clavier mecanique',350.00),(2,'Souris sans fil',150.00),(3,'Casque audio',450.00),(4,'Disque SSD',650.00),(5,'Ecran 24 pouces',1400.00);
/*!40000 ALTER TABLE `produits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock` (
  `id_produit` int NOT NULL,
  `quantite` int NOT NULL,
  PRIMARY KEY (`id_produit`),
  CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`id_produit`) REFERENCES `produits` (`id`),
  CONSTRAINT `stock_chk_1` CHECK ((`quantite` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES (1,20),(2,35),(3,15),(4,10),(5,8);
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `virements`
--

DROP TABLE IF EXISTS `virements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `virements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `compte_source` int NOT NULL,
  `compte_destination` int NOT NULL,
  `montant` decimal(12,2) NOT NULL,
  `date_virement` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `compte_source` (`compte_source`),
  KEY `compte_destination` (`compte_destination`),
  CONSTRAINT `virements_ibfk_1` FOREIGN KEY (`compte_source`) REFERENCES `comptes` (`id`),
  CONSTRAINT `virements_ibfk_2` FOREIGN KEY (`compte_destination`) REFERENCES `comptes` (`id`),
  CONSTRAINT `virements_chk_1` CHECK ((`montant` > 0)),
  CONSTRAINT `virements_chk_2` CHECK ((`compte_source` <> `compte_destination`))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `virements`
--

LOCK TABLES `virements` WRITE;
/*!40000 ALTER TABLE `virements` DISABLE KEYS */;
INSERT INTO `virements` VALUES (1,1,2,500.00,'2026-12-17 21:34:05'),(3,3,4,150.00,'2026-12-17 21:37:46'),(4,1,2,250.00,'2026-12-17 21:56:37');
/*!40000 ALTER TABLE `virements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'banque_lab7'
--

--
-- Dumping routines for database 'banque_lab7'
--
/*!50003 DROP PROCEDURE IF EXISTS `effectuer_virement` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `effectuer_virement`(
    IN p_source INT,
    IN p_destination INT,
    IN p_montant DECIMAL(12,2)
)
BEGIN
    DECLARE v_solde DECIMAL(12,2);

    -- Annulation automatique en cas d'erreur
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Verification du montant
    IF p_montant IS NULL OR p_montant <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Montant invalide';
    END IF;

    -- Verification des comptes
    IF p_source IS NULL OR p_destination IS NULL
       OR p_source = p_destination THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Comptes invalides';
    END IF;

    IF (SELECT COUNT(*) FROM comptes
        WHERE id IN (p_source, p_destination)) <> 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Compte inexistant';
    END IF;

    -- Verrouillage dans un ordre fixe
    SELECT solde INTO v_solde
    FROM comptes
    WHERE id = LEAST(p_source, p_destination)
    FOR UPDATE;

    SELECT solde INTO v_solde
    FROM comptes
    WHERE id = GREATEST(p_source, p_destination)
    FOR UPDATE;

    -- Recuperation du solde source
    SELECT solde INTO v_solde
    FROM comptes
    WHERE id = p_source
    FOR UPDATE;

    -- Verification du solde disponible
    IF v_solde < p_montant THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Solde insuffisant';
    END IF;

    UPDATE comptes
    SET solde = solde - p_montant
    WHERE id = p_source;

    UPDATE comptes
    SET solde = solde + p_montant
    WHERE id = p_destination;

    INSERT INTO virements
    (compte_source, compte_destination, montant)
    VALUES (p_source, p_destination, p_montant);

    COMMIT;

    SELECT 'Virement effectue avec succes' AS resultat;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 22:05:43
