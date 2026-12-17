USE banque_lab7;

-- Procedure de virement securise

DROP PROCEDURE IF EXISTS effectuer_virement;

DELIMITER $$

CREATE PROCEDURE effectuer_virement(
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

END$$

DELIMITER ;

-- Test d'un virement valide
CALL effectuer_virement(1, 2, 250);

-- Verification
SELECT * FROM comptes;
SELECT * FROM virements;

-- Test d'erreur a executer separement
-- CALL effectuer_virement(1, 2, 50000);