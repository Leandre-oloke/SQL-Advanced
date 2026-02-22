/*tilisez l’IS pour récupérer les informations associées aux autres éléments

On peut récupérer des informations sur de nombreux objets via l'INFORMATION_SCHEMA 
(fonctions, triggers…), il suffit de trouver la bonne table associée. Ci-dessous quelques 
exemples de récupérations d’informations intéressantes :*/


-- Récupérer les informations associées aux contraintes check
SELECT
*
FROM
information_schema.check_constraints
WHERE
constraint_catalog = 'dvdrental'
AND constraint_schema = 'public'
-- Récupérer les informations associées aux vues
SELECT
*
FROM
information_schema.views
WHERE
table_catalog = 'dvdrental'
AND table_schema = 'public'
-- Récupérer les informations associées aux triggers
SELECT
*
FROM
information_schema.triggers
WHERE
trigger_catalog = 'dvdrental'
AND trigger_schema = 'public'