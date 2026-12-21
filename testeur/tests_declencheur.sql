-- MATCH : joueur1 NULL
CREATE OR REPLACE FUNCTION test_declencheur_1() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (NULL, 1, NULL);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- MATCH : joueur2 NULL
CREATE OR REPLACE FUNCTION test_declencheur_2() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (1, NULL, NULL);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- MATCH : tournoi NULL
CREATE OR REPLACE FUNCTION test_declencheur_3() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (1, 2, NULL);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- MATCH : les deux joueurs sont identiques
CREATE OR REPLACE FUNCTION test_declencheur_4() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (1, 1, 1);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- MATCH : le déclencheur s'applique aussi aux mises à jour
CREATE OR REPLACE FUNCTION test_declencheur_5() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_club INTEGER;
    v_joueur1 INTEGER;
    v_joueur2 INTEGER;
    v_tournoi INTEGER;
    v_match INTEGER;
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club test déclencheur 5', 'Nantes', DATE '2000-01-01')
    RETURNING idClub INTO v_club;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur 1 test déclencheur 5', 1500, v_club)
    RETURNING idJoueur INTO v_joueur1;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur 2 test déclencheur 5', 1600, v_club)
    RETURNING idJoueur INTO v_joueur2;

    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test déclencheur 5')
    RETURNING idTournoi INTO v_tournoi;

    INSERT INTO MATCH (joueur1, joueur2, idTournoi)
    VALUES (v_joueur1, v_joueur2, v_tournoi)
    RETURNING idMatch INTO v_match;

    BEGIN
        UPDATE MATCH
        SET joueur2 = joueur1
        WHERE idMatch = v_match;

        RETURN FALSE;
    EXCEPTION WHEN SQLSTATE 'P0001' THEN
        DELETE FROM MATCH WHERE idMatch = v_match;
        DELETE FROM TOURNOI WHERE idTournoi = v_tournoi;
        DELETE FROM JOUEUR WHERE idJoueur IN (v_joueur1, v_joueur2);
        DELETE FROM CLUB WHERE idClub = v_club;
        RETURN TRUE;
    END;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- JOUEUR : elo NULL
CREATE OR REPLACE FUNCTION test_declencheur_6() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES ('Joueur test déclencheur 6', NULL);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- JOUEUR : elo égal à zéro
CREATE OR REPLACE FUNCTION test_declencheur_7() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES ('Joueur test déclencheur 7', 0);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- JOUEUR : elo négatif
CREATE OR REPLACE FUNCTION test_declencheur_8() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES ('Joueur test déclencheur 8', -1);

    RETURN FALSE;
EXCEPTION WHEN SQLSTATE 'P0001' THEN
    RETURN TRUE;
WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- JOUEUR : le déclencheur s'applique aussi aux mises à jour
CREATE OR REPLACE FUNCTION test_declencheur_9() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_joueur INTEGER;
BEGIN
    INSERT INTO JOUEUR (nom, elo)
    VALUES ('Joueur test déclencheur 9', 1500)
    RETURNING idJoueur INTO v_joueur;

    BEGIN
        UPDATE JOUEUR
        SET elo = 0
        WHERE idJoueur = v_joueur;

        RETURN FALSE;
    EXCEPTION WHEN SQLSTATE 'P0001' THEN
        DELETE FROM JOUEUR WHERE idJoueur = v_joueur;
        RETURN TRUE;
    END;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;
