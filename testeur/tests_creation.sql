-- Les logs de script c'est moche...

-- Création valide d'un club
CREATE OR REPLACE FUNCTION test_creation_1() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Échiquier Nantais', 'Nantes', DATE '2001-01-01');

    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Le nom du club est obligatoire
CREATE OR REPLACE FUNCTION test_creation_2() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES (NULL, 'Nantes', DATE '2001-01-01');

    RETURN FALSE; -- ça aurait dû échouer
EXCEPTION WHEN not_null_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- La ville du club est obligatoire
CREATE OR REPLACE FUNCTION test_creation_3() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Échiquier Nantais', NULL, DATE '2001-01-01');

    RETURN FALSE;
EXCEPTION WHEN not_null_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- La date de création du club est obligatoire
CREATE OR REPLACE FUNCTION test_creation_4() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Échiquier Nantais', 'Nantes', NULL);

    RETURN FALSE;
EXCEPTION WHEN not_null_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Création valide d'un joueur avec elo positif et sans club
CREATE OR REPLACE FUNCTION test_creation_5() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Alice', 1500, NULL);

    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Le nom du joueur est obligatoire
CREATE OR REPLACE FUNCTION test_creation_6() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES (NULL, 1500);

    RETURN FALSE;
EXCEPTION WHEN not_null_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Le classement elo est obligatoire
CREATE OR REPLACE FUNCTION test_creation_7() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES ('Alice', NULL);

    RETURN FALSE;
EXCEPTION WHEN OTHERS THEN
    RETURN TRUE;
END;
$$;


-- Le classement elo doit être strictement positif
CREATE OR REPLACE FUNCTION test_creation_8() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES ('Alice', 0);

    RETURN FALSE;
EXCEPTION WHEN OTHERS THEN
    RETURN TRUE;
END;
$$;


-- Le joueur ne peut pas référencer un club inexistant
CREATE OR REPLACE FUNCTION test_creation_9() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Alice', 1500, -999);

    RETURN FALSE;
EXCEPTION WHEN foreign_key_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Création valide d'un tournoi avec ville et date NULL
CREATE OR REPLACE FUNCTION test_creation_10() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO TOURNOI (nom, ville, date)
    VALUES ('Tournoi de test', NULL, NULL);

    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Le nom du tournoi est obligatoire
CREATE OR REPLACE FUNCTION test_creation_11() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO TOURNOI (nom, ville, date)
    VALUES (NULL, 'Nantes', DATE '2026-01-01');

    RETURN FALSE;
EXCEPTION WHEN not_null_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Création valide d'un match entre deux joueurs distincts
CREATE OR REPLACE FUNCTION test_creation_12() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_club INTEGER;
    v_joueur1 INTEGER;
    v_joueur2 INTEGER;
    v_tournoi INTEGER;
    v_match INTEGER;
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club test match', 'Nantes', DATE '2000-01-01')
    RETURNING idClub INTO v_club;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur test 1', 1500, v_club)
    RETURNING idJoueur INTO v_joueur1;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur test 2', 1600, v_club)
    RETURNING idJoueur INTO v_joueur2;

    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test match')
    RETURNING idTournoi INTO v_tournoi;

    INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi)
    VALUES (v_joueur1, v_joueur2, NULL, v_tournoi)
    RETURNING idMatch INTO v_match;

    DELETE FROM MATCH WHERE idMatch = v_match;
    DELETE FROM TOURNOI WHERE idTournoi = v_tournoi;
    DELETE FROM JOUEUR WHERE idJoueur IN (v_joueur1, v_joueur2);
    DELETE FROM CLUB WHERE idClub = v_club;

    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- joueur1 est obligatoire
CREATE OR REPLACE FUNCTION test_creation_13() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_tournoi INTEGER;
BEGIN
    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test joueur1')
    RETURNING idTournoi INTO v_tournoi;

    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (NULL, 1, v_tournoi);

    RETURN FALSE;
EXCEPTION WHEN OTHERS THEN
    RETURN TRUE;
END;
$$;


-- joueur2 est obligatoire
CREATE OR REPLACE FUNCTION test_creation_14() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_tournoi INTEGER;
BEGIN
    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test joueur2')
    RETURNING idTournoi INTO v_tournoi;

    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (1, NULL, v_tournoi);

    RETURN FALSE;
EXCEPTION WHEN OTHERS THEN
    RETURN TRUE;
END;
$$;


-- Le tournoi référencé doit exister
CREATE OR REPLACE FUNCTION test_creation_15() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (-1001, -1002, -1003);

    RETURN FALSE;
EXCEPTION WHEN foreign_key_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Le gagnant doit être NULL, 1 ou 2
CREATE OR REPLACE FUNCTION test_creation_16() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_tournoi INTEGER;
BEGIN
    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test gagnant')
    RETURNING idTournoi INTO v_tournoi;

    INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi)
    VALUES (1, 2, 3, v_tournoi);

    RETURN FALSE;
EXCEPTION WHEN check_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- Les deux joueurs d'un match doivent être différents
CREATE OR REPLACE FUNCTION test_creation_17() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_tournoi INTEGER;
BEGIN
    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test joueurs distincts')
    RETURNING idTournoi INTO v_tournoi;

    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (1, 1, v_tournoi);

    RETURN FALSE;
EXCEPTION WHEN OTHERS THEN
    RETURN TRUE;
END;
$$;


-- Le président d'un club doit être un joueur de ce même club
CREATE OR REPLACE FUNCTION test_creation_18() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_club1 INTEGER;
    v_club2 INTEGER;
    v_joueur INTEGER;
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club président test 1', 'Nantes', DATE '2000-01-01')
    RETURNING idClub INTO v_club1;

    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club président test 2', 'Rennes', DATE '2000-01-01')
    RETURNING idClub INTO v_club2;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur président test', 1500, v_club1)
    RETURNING idJoueur INTO v_joueur;

    -- Ce joueur appartient au club 1 : il ne peut pas présider le club 2.
    UPDATE CLUB
    SET idPresident = v_joueur
    WHERE idClub = v_club2;

    RETURN FALSE;
EXCEPTION WHEN foreign_key_violation THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;
