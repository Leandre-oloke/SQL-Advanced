/* Utilisez les vues information_schema.tables&information_schema.columnspour récupérer la liste
   des tables et le nombre de colonnes pour chaque table de la base de données DVD Rental.

    Utilisez la vuepg_stat_user_tablespour obtenir des statistiques sur l'utilisation des tables,
     comme le nombre de scans et d'insertions. Identifiez les tables les plus fréquemment interrogées.

    Combinez ces informations dans une seule table en faisant une jointure sur le nom des tables.*/


-- Récupérer des informations sur toutes les tables
SELECT
*
FROM
information_schema.tables
WHERE
table_catalog = 'dvdrental'
AND table_schema = 'public';
-- Récupérer des informations associées aux colonnes de la table `rental`
SELECT
*
FROM
information_schema.columns
WHERE
table_catalog = 'dvdrental'
AND table_schema = 'public'
AND table_name = 'rental'