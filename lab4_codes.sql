USE bibliotheque;

--Etape1: verification de la disponibilite des ouvrages
SELECT * FROM OUVRAGE;

--Etape2: verification de l'abonne
SELECT * FROM ABONNE 
WHERE id=1;

--Etape2:(suite) verification de la limite des emprunts
SELECT COUNT(*) AS nb_emprunts 
FROM EMPRUNT
WHERE abonne_id=1
AND date_fin IS NULL;

--Demarrer la transaction (commande preparatoire)
START TRANSACTION;

-- Etape3: marquer l'ouvrage comme non disponible automatiquement par le trigger

--Etape4: INSERT
INSERT INTO EMPRUNT(ouvrage_id, abonne_id)
VALUES(3,1);

--Etape5: VALIDATION DE TRANSACTION 
COMMIT;

--TEST1: Livre deja emprunte
START TRANSACTION;
INSERT INTO EMPRUNT(ouvrage_id, abonne_id)
VALUES(3,1);
ROLLBACK;

--TEST2: Verification du nbr d'emprunts actif(limite de 5 non testee)
SELECT COUNT(*) AS nb_emprunts
FROM EMPRUNT WHERE abonne_id=1 AND date_fin IS NULL;
--RESULTAT OBTENU LORS DE LA VERIFICATION INITIALE EST 3 emprunts actifs. 
--la limite de 5 emprunts n'a pas etre testee.
--TEST3: Verification de la coherence des donnees apres le retour du livre
--verifier de la disponibilite de l'ouvrage apres son retour

SELECT id, titre, disponible
FROM OUVRAGE
WHERE id=3;
--verifier l'enregistrement de l'emprunt apres le retour 
SELECT *
FROM EMPRUNT
WHERE ouvrage_id=3 AND abonne_id=1;


---- -----RETOUR D'UN LIVRE 
--ETAPE1: Verifier que l'emprunt existe et est actif

SELECT * 
FROM EMPRUNT 
WHERE ouvrage_id=3
AND abonne_id=1
AND date_fin IS NULL;

--Demarrer la transaction

START TRANSACTION;

--ETAPE3: marquer l'emprunt comme termine
UPDATE EMPRUNT
SET date_fin=CURRENT_DATE
WHERE ouvrage_id=3
AND abonne_id=1
AND date_fin IS NULL;

--ETAPE4: L'ouvrage devient disponible automatiquement
--grace au trigger trg_emprunt_update

--ETAPE5: valider la transaction
COMMIT; 




