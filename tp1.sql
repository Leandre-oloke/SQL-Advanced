-- Quelques commandes dans la base de données PostgreSQL
-- Afficher les statistiques de la base de données
SELECT * FROM pg_stat_database;
-- Afficher les statistiques des tables utilisateur
SELECT * FROM pg_stat_user_tables;
-- Afficher les statistiques des index
SELECT * FROM pg_stat_user_indexes;
-- Afficher les activités en cours
SELECT * FROM pg_stat_activity;