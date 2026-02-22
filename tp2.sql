/* Utilisez les vues information_schema.tables&information_schema.columnspour récupérer la liste
   des tables et le nombre de colonnes pour chaque table de la base de données DVD Rental.

    Utilisez la vuepg_stat_user_tablespour obtenir des statistiques sur l'utilisation des tables,
     comme le nombre de scans et d'insertions. Identifiez les tables les plus fréquemment interrogées.

    Combinez ces informations dans une seule table en faisant une jointure sur le nom des tables.*/

SELECT
    t.table_name,
    COUNT(c.column_name) AS column_count,
    s.seq_scan AS number_of_scans,
    s.n_tup_ins AS number_of_inserts
FROM
    information_schema.tables t
JOIN
    information_schema.columns c ON t.table_name = c.table_name
JOIN
    pg_stat_user_tables s ON t.table_name = s.relname
WHERE
    t.table_schema = 'public'
GROUP BY
    t.table_name, s.seq_scan, s.n_tup_ins
ORDER BY
    number_of_scans DESC;