# Devoir de Base de données : Gestion de compétitions et de club d'échecs


## Introduction

L’objectif de ce projet est de pratiquer les notions du cours en développant une base de données relationnelle sur le thème des échecs. Nous avons choisi ce sujet, l'un de nos membres ayant participé à des compétitions régionales d’échecs. La base de données doit permettre de gérer les joueurs, les clubs, les tournois et leurs matchs.


## Lancement de la BDD

```bash
psql -U postgres -h localhost \
-f creation.sql \
-f declencheur.sql \
-f procedure.sql \
-f vue.sql \
\
-f testeur/tests_creation.sql \
-f testeur/tests_declencheur.sql \
-f testeur/tests_procedures.sql \
-f testeur/main.sql
```


## Cahier des charges

On va lister des joueurs, des clubs, des tournois et des matchs. Les joueurs appartiennent à des clubs fédérés par un président, lui-même joueur. Ils jouent des matchs classés dans des tournois organisés dans diverses villes.

- Tout joueur, club, tournoi et match est caractérisé par son id.
- Un joueur possède un nom, un elo (cote de classement) et un club.
- Un club possède une ville, une date de création et un président.
- tournoi possède un nom, une ville et une date.
- Un match possède un id, un tournoi dans lequel il se déroule, un joueur 1, un joueur 2 et un gagnant qui vaut 1, 2 ou NULL si c'est match nul.

- Un joueur appartient à 0 ou 1 club.
- Un joueur a obligatoirement un nom et un elo, son elo est strictement positif.
- Un club est présidé par exactement un joueur et peut posséder 0 ou plusieurs joueurs.
- Un match réuni exactement 2 joueurs, avec 0 ou 1 gagnant.
- Un match doit obligatoirement avoir un tournoi.
- Un tournoi contient 0 ou plusieurs matchs.


## Procédures

Pour aider le développement de notre application, on produit différentes procédures, qui nous seront utiles :

- créer un JOUEUR :
    ```plpgSQL
    creerJoueur(p_nom, p_elo, p_idClub)
    ```

- Créer un club :
    ```plpgSQL
    creerClub(p\_nom, p\_ville, p\_dateCreation)
    ```

- Assigner un joueur à un club :
    ```plpgSQL
    assignerClub(p\_idJoueur, p\_idClub)
    ```

- Assigner un président à un club
    ```plpgSQL
    presidenceClub(p\_idClub, p\_idJoueur)
    ```

- Créer un tournoi
    ```plpgSQL
    creerTournoi(p\_nom, p\_ville, p\_date)
    ```

- Créer un match :
    ```plpgSQL
    creerMatch(p\_joueur1, p\_joueur2, p\_idTournoi, p\_gagnant)
    ```

- Changer l'elo d'un joueur :
    ```plpgSQL
    reclasserJoueur(p\_idJoueur, p\_nouvelElo)
    ```


## Triggers

À cela s'ajoutent plusieurs triggers, pour automatiser et renforcer le fonctionnement de la base de données :


\item Vérifier qu'un match possède deux joueurs et un tournoi :
    ```plpgSQL
    matchValide
    ```

\item Vérifier qu'un joueur possède un elo positif non nul :
    ```plpgSQL
    eloValide
    ```


## Vues

Enfin, différentes vues sont utilisées :

- Afficher les informations des joueurs croisées avec celles de leur club respectifs :
    ```SQL
    voirClub
    ```

- Afficher les informations d'un match avec celles de son tournoi :
    ``SQL
    voirTournoi
    ```



## Développement


### 1er fichier : creation.sql

La table est initiallement populée avec 8 joueurs, 3 clubs deux tournois et 8 matchs.
La table TOURNOI est initialisée avant la table MATCH afin d’y être référencé en clé étrangère.
La table JOUEUR référence CLUB en clé étrangère. Cependant on doit un président qui est clé étrangère de JOUEUR. Étant donné que l’on ne peut pas référencer une table qui n’existe pas encore, PRESIDENT est ajoutée seulement après avoir initialisé joueur à travers un ALTER.


### 2e fichier : procedure.sql

Le fichier possède 7 procédures (qui ont été décrites auparavant) :
- creerJoueur vérifie déjà dès la création du joueur la validité du nom, du club et de l’elo.
- assignerClub vérifie l’existence du club et joueur, mais retire également la présidence de l’ancien club si le joueur était président.
- reclasserJoueur vérifie que l’elo final est valide.
- presidenceClub en plus de vérifier leurs existences, on vérifie également qu’il s’agit d’un joueur du club en question.
- creerClub ne vérifie que le nom et la date, un club sans ville (en ligne) peut exister.
- creerTournoi ne vérifie que l’existence d’un nom car un tournoi sans ville (distanciel) et sans date (différé/asynchrone) peut exister.
- creerMatch s’assure que les deux joueurs sont distincts et que toutes les entrées existent.


### 3e fichier : declencheur.sql

matchValide s’assure que les matchs créés possèdent deux joueurs distincts dans un tournois existant. eloValide s’assure que les elos des joueurs sont bien positif non nul.
Note: ces triggers sont redondant car ce sont des valeurs déjà vérifiées par les procédures.

### 4e fichier : vues.sql

voirClub affiche la liste des clubs et leurs président.
VoirTournoi affiche la liste des matchs d’un tournoi, avec ces joueurs et le gagnant.



### 5e fichier : Tests

Un jeu de tests réalisé pour vérifier la consistance de la base de données dans différentes situations.


