/* Récupérer les paramètres de configuration du serveur PostgreSQL
   Cette requête affiche les paramètres de configuration du serveur PostgreSQL, y compris leur nom,
    valeur, unité, catégorie, description, contexte d'utilisation, type de variable, source de la 
    valeur, valeurs minimales et maximales, valeurs d'énumération, valeurs de démarrage et de
     réinitialisation, ainsi que les informations sur le fichier source et la ligne où le paramètre
      est défini. Elle permet également de savoir si un redémarrage est nécessaire pour que les
       modifications prennent effet. */


-- Récupérer les paramètres de configuration du serveur
SELECT
name,
setting,
unit,
category,
short_desc,
extra_desc,
context,
vartype,
source,
min_val,
max_val,
enumvals,
boot_val,
reset_val,
sourcefile,
sourceline,
pending_restart
FROM pg_settings;