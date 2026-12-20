-- Club 1
INSERT INTO CLUB (nom, ville, dateCreation) VALUES ('Échiquier Nantais', 'Nantes', '2001-01-01');
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Jean-Pascal', 1400, 1);
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Dominique', 1200, 1);

-- Club 2
INSERT INTO CLUB (nom, ville, dateCreation) VALUES ('Cavaliers bretons', 'Nantes', '2002-02-02');
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Antoinette', 1450, 2);
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Martin', 1300, 2);
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Pierre', 1050, 2);

-- Club 3
INSERT INTO CLUB (nom, ville, dateCreation) VALUES ('Les fous de la Loire', 'Rezé', '2003-03-03');
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Lucas', 1500, 3);
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Alexandre', 1650, 3);
INSERT INTO JOUEUR (nom, elo, idClub) VALUES ('Louis', 1800, 3);

-- Présidents des clubs
UPDATE CLUB SET idPresident = 1 WHERE idClub = 1;
UPDATE CLUB SET idPresident = 3 WHERE idClub = 2;
UPDATE CLUB SET idPresident = 8 WHERE idClub = 3;

-- Tournois
INSERT INTO TOURNOI (nom, ville, date) VALUES ('Départementale Loire-Atlantique 2018', 'Nantes', '2018-04-11');
INSERT INTO TOURNOI (nom, ville, date) VALUES ('Départementale Loire-Atlantique 2019', 'Nantes', '2019-04-02');

-- Départementale 2018
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (1, 3, 2, 1);
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (2, 5, 1, 1);
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (6, 7, 2, 1);
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (3, 7, NULL, 1);

-- Départementale 2019
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (8, 3, 1, 2);
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (1, 4, 1, 2);
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (5, 2, 2, 2);
INSERT INTO MATCH (joueur1, joueur2, gagnant, idTournoi) VALUES (6, 8, NULL, 2);
