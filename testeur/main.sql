-- Structure :
-- Chaque fonction réunie différents tests réalisés,
-- qui sont exécutés dans ce script, sous forme de procédures


-- NB : Le premier qui me dit "oui c'est de l'ia" je lui fais manger mon clavier.
-- Cela dit, allez voir ce tuto, et plus généralemet ses autre tutos aussi, c'est très intéressant :
-- https://www.youtube.com/watch?v=hKXsGZGeOic



CREATE OR REPLACE PROCEDURE run_test_creation()
LANGUAGE plpgsql
AS $$
DECLARE
    lancement_test text := chr(27) || '[s';
    test_ok  text := E'\033[2K\0338\033[32mPassed\033[0m';
    test_nok text := E'\033[2K\0338\033[31mFailed\033[0m';
    res BOOLEAN;
BEGIN
    RAISE NOTICE '%Test de CREATION.sql%', chr(27)||'[34m', chr(27)||'[0m';

    FOR i IN 1..18 LOOP
        RAISE NOTICE E'Test  %\t%', i, lancement_test;

        -- C'est IMMOOOOONDE mais ça marche x)))
        res := CASE i
            WHEN 1 THEN test_creation_1()
            WHEN 2 THEN test_creation_2()
            WHEN 3 THEN test_creation_3()
            WHEN 4 THEN test_creation_4()
            WHEN 5 THEN test_creation_5()
            WHEN 6 THEN test_creation_6()
            WHEN 7 THEN test_creation_7()
            WHEN 8 THEN test_creation_8()
            WHEN 9 THEN test_creation_9()
            WHEN 10 THEN test_creation_10()
            WHEN 11 THEN test_creation_11()
            WHEN 12 THEN test_creation_12()
            WHEN 13 THEN test_creation_13()
            WHEN 14 THEN test_creation_14()
            WHEN 15 THEN test_creation_15()
            WHEN 16 THEN test_creation_16()
            WHEN 17 THEN test_creation_17()
            WHEN 18 THEN test_creation_18()
            ELSE FALSE
        END;

        RAISE NOTICE '%', CASE WHEN res THEN test_ok ELSE test_nok END;
    END LOOP;
END;
$$;


CREATE OR REPLACE PROCEDURE run_test_declencheur()
LANGUAGE plpgsql
AS $$
DECLARE
    lancement_test text := chr(27) || '[s';
    test_ok  text := E'\033[2K\0338\033[32mPassed\033[0m';
    test_nok text := E'\033[2K\0338\033[31mFailed\033[0m';
    res BOOLEAN;
BEGIN
    RAISE NOTICE '%Test de DECLENCHEUR.sql%', chr(27)||'[34m', chr(27)||'[0m';

    FOR i IN 1..9 LOOP
        RAISE NOTICE E'Test  %\t%', i, lancement_test;

        -- C'est IMMOOOOONDE mais ça marche x)))
        res := CASE i
            WHEN 1 THEN test_declencheur_1()
            WHEN 2 THEN test_declencheur_2()
            WHEN 3 THEN test_declencheur_3()
            WHEN 4 THEN test_declencheur_4()
            WHEN 5 THEN test_declencheur_5()
            WHEN 6 THEN test_declencheur_6()
            WHEN 7 THEN test_declencheur_7()
            WHEN 8 THEN test_declencheur_8()
            WHEN 9 THEN test_declencheur_9()
            ELSE FALSE
        END;

        RAISE NOTICE '%', CASE WHEN res THEN test_ok ELSE test_nok END;
    END LOOP;
END;
$$;


CREATE OR REPLACE PROCEDURE run_test_procedures()
LANGUAGE plpgsql
AS $$
DECLARE
    lancement_test text := chr(27) || '[s';
    test_ok  text := E'\033[2K\0338\033[32mPassed\033[0m';
    test_nok text := E'\033[2K\0338\033[31mFailed\033[0m';
    res BOOLEAN;
BEGIN
    RAISE NOTICE '%Test de PROCEDURES.sql%', chr(27)||'[34m', chr(27)||'[0m';

    FOR i IN 1..15 LOOP
        RAISE NOTICE E'Test  %\t%', i, lancement_test;

        -- C'est IMMOOOOONDE mais ça marche x)))
        res := CASE i
            WHEN 1 THEN test_procedure_1()
            WHEN 2 THEN test_procedure_2()
            WHEN 3 THEN test_procedure_3()
            WHEN 4 THEN test_procedure_4()
            WHEN 5 THEN test_procedure_5()
            WHEN 6 THEN test_procedure_6()
            WHEN 7 THEN test_procedure_7()
            WHEN 8 THEN test_procedure_8()
            WHEN 9 THEN test_procedure_9()
            WHEN 10 THEN test_procedure_10()
            WHEN 11 THEN test_procedure_11()
            WHEN 12 THEN test_procedure_12()
            WHEN 13 THEN test_procedure_13()
            WHEN 14 THEN test_procedure_14()
            WHEN 15 THEN test_procedure_15()
            ELSE FALSE
        END;

        RAISE NOTICE '%', CASE WHEN res THEN test_ok ELSE test_nok END;
    END LOOP;
END;
$$;



BEGIN;

CALL run_test_creation();

CALL run_test_declencheur();

CALL run_test_procedures();

ROLLBACK;