-- DROP VIEW IF EXISTS voirClub;

CREATE OR REPLACE VIEW voirClub AS
SELECT
    C.idClub,
    C.nom AS nomClub,
    C.ville,
    C.dateCreation,
    P.nom AS president
FROM CLUB C
LEFT JOIN JOUEUR P ON P.idJoueur = C.idPresident;

-- DROP VIEW IF EXISTS voirTournoi;

CREATE OR REPLACE VIEW voirTournoi AS
SELECT
    T.idTournoi,
    T.nom AS nomTournoi,
    T.date,
    M.idMatch,
    J1.nom AS joueur1,
    J2.nom AS joueur2,
    CASE M.gagnant
        WHEN 1 THEN J1.nom
        WHEN 2 THEN J2.nom
        ELSE NULL
    END AS gagnant
FROM TOURNOI T
LEFT JOIN MATCH M ON M.idTournoi = T.idTournoi
LEFT JOIN JOUEUR J1 ON J1.idJoueur = M.joueur1
LEFT JOIN JOUEUR J2 ON J2.idJoueur = M.joueur2;
