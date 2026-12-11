Je débute, je suis sur Mac, et je viens de lancer le script installer-mac.sh (Docker Desktop, DDEV, Git, GitHub CLI). Le projet est cloné dans ~/Projets/meteofactory. Aide-moi à faire tourner le site en local pour commencer les maquettes du thème. Explique chaque commande en une phrase simple avant de la lancer, et arrête-toi pour me demander quand c'est à moi d'agir dans le navigateur.

Contexte du projet (à vérifier dans les fichiers, ne pas deviner) :
- POC « Usine à sites » Météo-France : Drupal 12.0.0-rc1 en multisite, avec DDEV (projet `usine-meteo`, PHP 8.5, MariaDB 11.8, voir .ddev/config.yaml).
- 2 sites : `default` (le site modèle, https://usine-meteo.ddev.site) et `alpha` (le premier client, https://alpha.usine-meteo.ddev.site, base de données MariaDB séparée nommée `alpha`, voir web/sites/sites.php).
- Code maison : module web/modules/custom/meteo_previsions (page /meteo/{ville}) et thème web/themes/custom/meteo_modele.
- La base de données n'est pas dans Git : il faut installer Drupal sur mon poste.
- Drush n'a pas encore de version compatible Drupal 12 : ne pas l'ajouter. L'installation passe par l'installateur web (/core/install.php), car l'installation en ligne de commande force SQLite.

À faire, dans l'ordre :
1. Vérifie que docker, ddev, git et gh répondent, et que Docker Desktop tourne. Si quelque chose manque, dis-moi quoi relancer.
2. Dans ~/Projets/meteofactory : `ddev start`, puis `ddev composer install`.
3. Site `default` : donne-moi le lien de l'installateur web et les valeurs à saisir (profil Standard, la base est déjà configurée par DDEV). Attends que je te dise que c'est fini.
4. Site `alpha` : crée la base `alpha` dans MariaDB avec les droits pour l'utilisateur `db`, puis un fichier web/sites/alpha/settings.local.php qui pointe vers cette base (ce fichier est ignoré par Git, c'est normal). Donne-moi ensuite le lien de l'installateur web d'alpha. Attends que je te dise que c'est fini.
5. Active le module `meteo_previsions` sur alpha (via le back-office si Drush est indisponible : dis-moi où cliquer), puis vérifie que https://alpha.usine-meteo.ddev.site/meteo/lyon affiche des prévisions.
6. Note mes identifiants admin locaux dans IDENTIFIANTS-LOCAUX.txt à la racine du projet (fichier ignoré par Git).
7. Termine par un récapitulatif : les adresses des sites, où se trouve le thème `meteo_modele` pour les maquettes, et les 3 commandes à retenir (`ddev start`, `ddev stop`, `ddev launch`).

Règles :
- Ne fais aucun commit et aucun push sans me le demander.
- Ne modifie pas les fichiers suivis par Git pendant cette installation. Si quelque chose semble cassé dans le code, explique-le-moi au lieu de corriger.
- En cas d'erreur, explique-la simplement avant de proposer une solution.
