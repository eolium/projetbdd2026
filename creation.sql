CREATE TABLE IF NOT EXISTS CLUB (
    idClub INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    dateCreation DATE NOT NULL,
    idPresident INTEGER NULL
);

CREATE TABLE IF NOT EXISTS JOUEUR (
    idJoueur INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    elo INTEGER NOT NULL CHECK (elo > 0),
    idClub INTEGER NULL REFERENCES CLUB (idClub),

    CONSTRAINT uq_joueur_id_club UNIQUE (idJoueur, idClub)
);

-- On ne peut pas référencer une table qui n existe pas encore, d ou l usage de ALTER pour modifier CLUB par la suite.
-- Si idPresident est NULL, la contrainte n est pas vérifiée (MATCH SIMPLE par défaut).
ALTER TABLE CLUB
    ADD CONSTRAINT fk_club_president
    FOREIGN KEY (idPresident, idClub) REFERENCES JOUEUR (idJoueur, idClub);

CREATE TABLE IF NOT EXISTS TOURNOI (
    idTournoi INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NULL,
    date DATE NULL
);

CREATE TABLE IF NOT EXISTS MATCH (
    idMatch INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    joueur1 INTEGER NOT NULL REFERENCES JOUEUR (idJoueur),
    joueur2 INTEGER NOT NULL REFERENCES JOUEUR (idJoueur),
    gagnant INTEGER NULL CHECK (gagnant IN (1, 2)),  -- NULL = pas de gagnant
    idTournoi INTEGER NOT NULL REFERENCES TOURNOI (idTournoi),

    CONSTRAINT ck_match_joueurs_distincts CHECK (joueur1 <> joueur2) -- Les deux joueurs doivent etre distincts
);