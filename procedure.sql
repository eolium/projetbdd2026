CREATE OR REPLACE PROCEDURE creerJoueur(
    p_nom VARCHAR,
    p_elo INTEGER,
    p_idClub INTEGER DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
  IF p_nom IS NULL OR trim(p_nom) = '' THEN
    RAISE EXCEPTION 'Le nom du joueur est obligatoire';
  END IF;

  IF p_elo IS NULL OR p_elo <= 0 THEN
    RAISE EXCEPTION 'Un elo est strictement positif';
  END IF;

  IF p_idClub IS NOT NULL -- Club soit existe soit est nul
    AND NOT EXISTS (SELECT 1 FROM CLUB WHERE CLUB.idClub = p_idClub) THEN
      RAISE EXCEPTION 'Le club n existe pas';
  END IF;

  INSERT INTO JOUEUR (nom, elo, idClub)
  VALUES (p_nom, p_elo, p_idClub);
END;
$$;

CREATE OR REPLACE PROCEDURE assignerClub(
    p_idJoueur INTEGER,
    p_idClub INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
  ancienClub INTEGER;
BEGIN
  SELECT J.idClub INTO ancienClub
  FROM JOUEUR J
  WHERE J.idJoueur = p_idJoueur;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Le joueur n existe pas';
  END IF;

  IF p_idClub IS NOT NULL
    AND NOT EXISTS (SELECT 1 FROM CLUB WHERE CLUB.idClub = p_idClub) THEN
      RAISE EXCEPTION 'Le club n existe pas';
  END IF;

  IF ancienClub IS NOT DISTINCT FROM p_idClub THEN
    RETURN;
  END IF;

  -- Si le joueur était président, l ancien club se retrouve sans président
  UPDATE CLUB
  SET idPresident = NULL
  WHERE idPresident = p_idJoueur;

  UPDATE JOUEUR
  SET idClub = p_idClub
  WHERE idJoueur = p_idJoueur;
END;
$$;

CREATE OR REPLACE PROCEDURE reclasserJoueur(
  p_idJoueur INTEGER,
  p_nouvelElo INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
  IF p_nouvelElo IS NULL OR p_nouvelElo <= 0 THEN
    RAISE EXCEPTION 'Un elo doit etre strictement positif';
  END IF;

  UPDATE JOUEUR
  SET elo = p_nouvelElo
  WHERE idJoueur = p_idJoueur;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Le joueur n existe pas';
  END IF;
END;
$$;

CREATE OR REPLACE PROCEDURE creerClub(
    p_nom VARCHAR,
    p_ville VARCHAR,
    p_dateCreation DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
  IF p_nom IS NULL OR trim(p_nom) = '' THEN
    RAISE EXCEPTION 'Le nom du club est obligatoire';
  END IF;

  IF p_dateCreation IS NULL THEN
    RAISE EXCEPTION 'La date de creation est obligatoire';
  END IF;

  INSERT INTO CLUB (nom, ville, dateCreation)
  VALUES (p_nom, p_ville, p_dateCreation);
END;
$$;

CREATE OR REPLACE PROCEDURE presidenceClub(
    p_idClub INTEGER,
    p_idJoueur INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
  clubDuJoueur INTEGER;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM CLUB WHERE CLUB.idClub = p_idClub) THEN
    RAISE EXCEPTION 'Le club n existe pas';
  END IF;

  SELECT J.idClub INTO clubDuJoueur
  FROM JOUEUR J
  WHERE J.idJoueur = p_idJoueur;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Le joueur n existe pas';
  END IF;

  -- Le président doit appartenir au club
  IF clubDuJoueur IS DISTINCT FROM p_idClub THEN
    RAISE EXCEPTION 'Le president doit appartenir au club';
  END IF;

  UPDATE CLUB
  SET idPresident = p_idJoueur
  WHERE idClub = p_idClub;
END;
$$;

CREATE OR REPLACE PROCEDURE creerTournoi(
    p_nom VARCHAR,
    p_ville VARCHAR,
    p_date DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
  IF p_nom IS NULL OR trim(p_nom) = '' THEN
    RAISE EXCEPTION 'Le nom du tournoi est obligatoire';
  END IF;

  INSERT INTO TOURNOI (nom, ville, date)
  VALUES (p_nom, p_ville, p_date);
END;
$$;

CREATE OR REPLACE PROCEDURE creerMatch(
    p_joueur1 INTEGER,
    p_joueur2 INTEGER,
    p_idTournoi INTEGER,
    p_gagnant INTEGER DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
  IF p_joueur1 IS NULL OR p_joueur2 IS NULL THEN
    RAISE EXCEPTION 'Un match doit posseder deux joueurs';
  END IF;

  IF p_joueur1 = p_joueur2 THEN
    RAISE EXCEPTION 'Les deux joueurs d un match doivent etre distincts';
  END IF;

  IF p_gagnant IS NOT NULL AND p_gagnant NOT IN (1, 2) THEN
    RAISE EXCEPTION 'Le gagnant doit valoir 1, 2 ou NULL';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM TOURNOI WHERE TOURNOI.idTournoi = p_idTournoi) THEN
    RAISE EXCEPTION 'Le tournoi n existe pas';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM JOUEUR WHERE JOUEUR.idJoueur = p_joueur1) THEN
    RAISE EXCEPTION 'Le joueur 1 n existe pas';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM JOUEUR WHERE JOUEUR.idJoueur = p_joueur2) THEN
    RAISE EXCEPTION 'Le joueur 2 n existe pas';
  END IF;

  INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi)
  VALUES (p_joueur1, p_joueur2, p_gagnant, p_idTournoi);
END;
$$;
