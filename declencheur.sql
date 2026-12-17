CREATE OR REPLACE FUNCTION matchValide() RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.joueur1 IS NULL OR NEW.joueur2 IS NULL THEN
    RAISE EXCEPTION 'Un match doit posséder deux joueurs';
  END IF;

  IF NEW.idTournoi IS NULL THEN
    RAISE EXCEPTION 'Un match doit appartenir à un tournoi';
  END IF;

  IF NEW.joueur1 = NEW.joueur2 THEN
    RAISE EXCEPTION 'Les deux joueurs d un match doivent etre distincts';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS matchValide ON MATCH;

CREATE TRIGGER matchValide
  BEFORE INSERT OR UPDATE ON MATCH
  FOR EACH ROW
  EXECUTE FUNCTION matchValide();


CREATE OR REPLACE FUNCTION eloValide() RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.elo IS NULL OR NEW.elo <= 0 THEN
    RAISE EXCEPTION 'Un elo doit etre positif non nul';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS eloValide ON JOUEUR;

CREATE TRIGGER eloValide
  BEFORE INSERT OR UPDATE ON JOUEUR
  FOR EACH ROW
  EXECUTE FUNCTION eloValide();