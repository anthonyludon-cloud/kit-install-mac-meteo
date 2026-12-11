# Installer le POC Météo sur ton Mac

Compte 30 à 45 minutes, sur une bonne connexion internet. Tu n'as besoin d'aucune connaissance technique.

## Avant de commencer
- Accepte l'invitation GitHub d'Antho au dépôt `meteofactory` (mail de GitHub, ou https://github.com/notifications).
- Garde ton mot de passe de session Mac sous la main : il te sera demandé 1 ou 2 fois. Quand tu le tapes, rien ne s'affiche à l'écran. C'est normal.

## Étape 1 : installer les outils (dans l'app Terminal)
1. Dézippe `kit-install-mac.zip` dans ton dossier **Téléchargements**.
2. Ouvre l'app **Terminal** : Cmd + Espace, tape « Terminal », Entrée.
3. Copie-colle cette ligne, puis appuie sur Entrée :
   ```
   bash ~/Downloads/kit-install-mac/installer-mac.sh
   ```
   Si tu as téléchargé le kit depuis GitHub (bouton **Code**, puis **Download ZIP**), le dossier s'appelle `kit-install-mac-meteo-main` : la ligne devient
   ```
   bash ~/Downloads/kit-install-mac-meteo-main/installer-mac.sh
   ```
4. Suis les messages à l'écran. Quand **Docker Desktop** s'ouvre, clique sur **Accept**, puis sur **Skip** si on te propose de créer un compte.

Pourquoi le Terminal et pas Claude Code pour cette étape ? Certaines installations demandent ton mot de passe Mac, et Claude Code ne peut pas le saisir à ta place.

Le script peut être relancé sans risque : ce qui est déjà installé est sauté.

## Étape 2 : lancer le site (dans Claude Code)
1. Dans le Terminal, tape :
   ```
   cd ~/Projets/meteofactory && claude
   ```
2. Ouvre `PROMPT-CLAUDE-CODE.md`, copie tout son contenu, colle-le dans Claude Code, puis appuie sur Entrée.
3. Claude Code te guide. À deux moments, il te donne un lien à ouvrir dans ton navigateur pour installer un site : suis ses indications, puis dis-lui « c'est fait ».

## À la fin, tu as
- le site modèle : https://usine-meteo.ddev.site
- le site client Alpha : https://alpha.usine-meteo.ddev.site (page test : `/meteo/lyon`)
- le thème à maquetter : `web/themes/custom/meteo_modele`

## Au quotidien
- Démarrer : ouvre Docker Desktop, puis lance `ddev start` dans `~/Projets/meteofactory`.
- Arrêter : `ddev stop`.
- En cas de souci : copie le message d'erreur dans Claude Code et écris « Explique-moi cette erreur simplement et corrige-la ».
