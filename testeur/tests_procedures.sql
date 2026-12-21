-- creerJoueur : création valide
CREATE OR REPLACE FUNCTION test_procedure_1() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_nom TEXT := 'Test procedure 1';
BEGIN
    CALL creerJoueur(v_nom, 1500);
    DELETE FROM JOUEUR WHERE nom = v_nom;
    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- creerJoueur : elo invalide refusé
CREATE OR REPLACE FUNCTION test_procedure_2() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL creerJoueur('Test procedure 2', 0);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- creerJoueur : club inexistant refusé
CREATE OR REPLACE FUNCTION test_procedure_3() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL creerJoueur('Test procedure 3', 1500, -999999);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- assignerClub : joueur inexistant refusé
CREATE OR REPLACE FUNCTION test_procedure_4() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL assignerClub(-999999, NULL);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- reclasserJoueur : elo invalide refusé
CREATE OR REPLACE FUNCTION test_procedure_5() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL reclasserJoueur(-999999, 0);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- reclasserJoueur : joueur inexistant refusé
CREATE OR REPLACE FUNCTION test_procedure_6() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL reclasserJoueur(-999999, 1500);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- creerClub : création valide
CREATE OR REPLACE FUNCTION test_procedure_7() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_nom TEXT := 'Test procedure 7';
BEGIN
    CALL creerClub(v_nom, 'Nantes', DATE '2000-01-01');
    DELETE FROM CLUB WHERE nom = v_nom;
    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- presidenceClub : président valide appartenant au club
CREATE OR REPLACE FUNCTION test_procedure_8() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_club INTEGER;
    v_joueur INTEGER;
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club test procedure 8', 'Nantes', DATE '2000-01-01')
    RETURNING idClub INTO v_club;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur test procedure 8', 1500, v_club)
    RETURNING idJoueur INTO v_joueur;

    CALL presidenceClub(v_club, v_joueur);

    UPDATE CLUB
    SET idPresident = NULL
    WHERE idClub = v_club;

    DELETE FROM JOUEUR WHERE idJoueur = v_joueur;
    DELETE FROM CLUB WHERE idClub = v_club;

    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- presidenceClub : joueur appartenant à un autre club refusé
CREATE OR REPLACE FUNCTION test_procedure_9() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_club1 INTEGER;
    v_club2 INTEGER;
    v_joueur INTEGER;
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club 1 test procedure 9', 'Nantes', DATE '2000-01-01')
    RETURNING idClub INTO v_club1;

    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club 2 test procedure 9', 'Rennes', DATE '2000-01-01')
    RETURNING idClub INTO v_club2;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur test procedure 9', 1500, v_club1)
    RETURNING idJoueur INTO v_joueur;

    BEGIN
        CALL presidenceClub(v_club2, v_joueur);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        DELETE FROM JOUEUR WHERE idJoueur = v_joueur;
        DELETE FROM CLUB WHERE idClub IN (v_club1, v_club2);
        RETURN TRUE;
    END;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- creerTournoi : création valide
CREATE OR REPLACE FUNCTION test_procedure_10() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_nom TEXT := 'Test procedure 10';
BEGIN
    CALL creerTournoi(v_nom, 'Nantes', DATE '2026-01-01');
    DELETE FROM TOURNOI WHERE nom = v_nom;
    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- creerTournoi : nom vide refusé
CREATE OR REPLACE FUNCTION test_procedure_11() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL creerTournoi('   ', 'Nantes', DATE '2026-01-01');
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- creerMatch : création valide
CREATE OR REPLACE FUNCTION test_procedure_12() RETURNS BOOL LANGUAGE plpgsql AS $$
DECLARE
    v_club INTEGER;
    v_joueur1 INTEGER;
    v_joueur2 INTEGER;
    v_tournoi INTEGER;
BEGIN
    INSERT INTO CLUB (nom, ville, dateCreation)
    VALUES ('Club test procedure 12', 'Nantes', DATE '2000-01-01')
    RETURNING idClub INTO v_club;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur 1 test procedure 12', 1500, v_club)
    RETURNING idJoueur INTO v_joueur1;

    INSERT INTO JOUEUR (nom, elo, idClub)
    VALUES ('Joueur 2 test procedure 12', 1600, v_club)
    RETURNING idJoueur INTO v_joueur2;

    INSERT INTO TOURNOI (nom)
    VALUES ('Tournoi test procedure 12')
    RETURNING idTournoi INTO v_tournoi;

    CALL creerMatch(v_joueur1, v_joueur2, v_tournoi);

    DELETE FROM MATCH
    WHERE joueur1 = v_joueur1 AND joueur2 = v_joueur2
      AND idTournoi = v_tournoi;
    DELETE FROM TOURNOI WHERE idTournoi = v_tournoi;
    DELETE FROM JOUEUR WHERE idJoueur IN (v_joueur1, v_joueur2);
    DELETE FROM CLUB WHERE idClub = v_club;

    RETURN TRUE;
EXCEPTION WHEN OTHERS THEN
    RETURN FALSE;
END;
$$;


-- creerMatch : joueurs identiques refusés
CREATE OR REPLACE FUNCTION test_procedure_13() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL creerMatch(1, 1, 1);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- creerMatch : gagnant invalide refusé
CREATE OR REPLACE FUNCTION test_procedure_14() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL creerMatch(1, 2, 1, 3);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;


-- creerMatch : tournoi inexistant refusé
CREATE OR REPLACE FUNCTION test_procedure_15() RETURNS BOOL LANGUAGE plpgsql AS $$
BEGIN
    BEGIN
        CALL creerMatch(1, 2, -999999);
        RETURN FALSE;
    EXCEPTION WHEN OTHERS THEN
        RETURN TRUE;
    END;
END;
$$;
