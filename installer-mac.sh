#!/bin/bash
# =====================================================================
#  Installation des outils du POC « Usine à sites Météo-France » (Mac)
#  Installe : Homebrew, Git, GitHub CLI, Docker Desktop, DDEV,
#             VS Code, Claude Code (si absent), puis clone le projet.
#  À lancer dans l'app Terminal :  bash ~/Downloads/kit-install-mac/installer-mac.sh
#  Le script peut être relancé sans risque : ce qui est déjà installé est sauté.
# =====================================================================

set -u
DEPOT="anthonyludon-cloud/meteofactory"
DOSSIER_PROJET="$HOME/Projets/meteofactory"

vert()  { printf "\033[32m✔ %s\033[0m\n" "$1"; }
bleu()  { printf "\n\033[34m▶ %s\033[0m\n" "$1"; }
jaune() { printf "\033[33m⚠ %s\033[0m\n" "$1"; }
stop()  { printf "\n\033[31m✘ %s\033[0m\n" "$1"; printf "Copie ce message dans Claude Code pour qu'il t'aide.\n"; exit 1; }
existe() { command -v "$1" >/dev/null 2>&1; }

echo "=============================================================="
echo " Installation du POC Météo — environ 15 à 30 minutes"
echo " Ton mot de passe de session Mac sera demandé 1 ou 2 fois :"
echo " c'est normal, rien ne s'affiche quand tu le tapes."
echo "=============================================================="

# --- 0. Vérifications de base ----------------------------------------
[ "$(uname)" = "Darwin" ] || stop "Ce script est fait pour un Mac."
VERSION_MACOS=$(sw_vers -productVersion | cut -d. -f1)
[ "$VERSION_MACOS" -ge 13 ] || jaune "macOS $VERSION_MACOS : Docker Desktop demande en général une version récente de macOS. Si l'installation de Docker échoue, mets le Mac à jour."
ARCH=$(uname -m)
vert "Mac détecté : macOS $(sw_vers -productVersion), processeur $ARCH"

# --- 1. Outils développeur Apple (git de base) ----------------------
bleu "1/8 Outils développeur Apple"
if xcode-select -p >/dev/null 2>&1; then
  vert "Déjà installés"
else
  xcode-select --install 2>/dev/null
  echo "Une fenêtre s'est ouverte : clique sur « Installer » et attends la fin."
  until xcode-select -p >/dev/null 2>&1; do sleep 10; done
  vert "Installés"
fi

# --- 2. Homebrew (le « magasin d'applications » en ligne de commande) -
bleu "2/8 Homebrew"
if ! existe brew; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" \
    || stop "L'installation de Homebrew a échoué."
fi
# Rendre brew disponible dans ce terminal et les suivants
if [ -x /opt/homebrew/bin/brew ]; then BREW=/opt/homebrew/bin/brew; else BREW=/usr/local/bin/brew; fi
eval "$($BREW shellenv)"
grep -q "brew shellenv" "$HOME/.zprofile" 2>/dev/null \
  || echo "eval \"\$($BREW shellenv)\"" >> "$HOME/.zprofile"
vert "Homebrew $(brew --version | head -1 | cut -d' ' -f2)"

# --- 3. Git et GitHub CLI -------------------------------------------
bleu "3/8 Git et GitHub CLI"
brew list git >/dev/null 2>&1 || brew install git || stop "Installation de Git impossible."
existe gh || brew install gh || stop "Installation de GitHub CLI impossible."
vert "$(git --version) / gh $(gh --version | head -1 | cut -d' ' -f3)"

# --- 4. Docker Desktop ----------------------------------------------
bleu "4/8 Docker Desktop"
if [ -d "/Applications/Docker.app" ]; then
  vert "Déjà installé"
else
  brew install --cask docker-desktop 2>/dev/null || brew install --cask docker \
    || stop "Installation de Docker Desktop impossible."
  vert "Installé"
fi
if ! docker info >/dev/null 2>&1; then
  open -a Docker
  echo ""
  echo "  Docker Desktop s'ouvre. Au premier lancement :"
  echo "   1. accepte les conditions d'utilisation (Accept) ;"
  echo "   2. choisis « Use recommended settings » si on te le propose ;"
  echo "   3. tu peux passer la création de compte (Skip)."
  echo "  J'attends que Docker soit prêt (5 minutes maximum)..."
  for i in $(seq 1 60); do docker info >/dev/null 2>&1 && break; sleep 5; done
fi
docker info >/dev/null 2>&1 || stop "Docker ne démarre pas. Ouvre Docker Desktop à la main, attends la baleine verte en haut de l'écran, puis relance ce script."
vert "Docker prêt ($(docker --version | cut -d' ' -f3 | tr -d ,))"

# --- 5. DDEV (fait tourner Drupal dans Docker) ----------------------
bleu "5/8 DDEV"
existe ddev || brew install ddev/ddev/ddev || stop "Installation de DDEV impossible."
existe mkcert || brew install mkcert
mkcert -install || jaune "Certificat local non installé : les sites marcheront en http, avec un avertissement en https."
vert "$(ddev --version)"

# --- 6. VS Code -----------------------------------------------------
bleu "6/8 VS Code"
if [ -d "/Applications/Visual Studio Code.app" ]; then
  vert "Déjà installé"
else
  brew install --cask visual-studio-code && vert "Installé" || jaune "VS Code non installé (pas bloquant)."
fi

# --- 7. Claude Code -------------------------------------------------
bleu "7/8 Claude Code"
if existe claude; then
  vert "Déjà installé"
else
  curl -fsSL https://claude.ai/install.sh | bash && vert "Installé (ferme et rouvre le Terminal pour l'utiliser)" \
    || jaune "Claude Code non installé : voir https://claude.com/claude-code"
fi

# --- 8. Connexion GitHub et récupération du projet ------------------
bleu "8/8 Projet meteofactory"
if ! gh auth status >/dev/null 2>&1; then
  echo "Connexion à GitHub : réponds aux questions avec les choix par défaut"
  echo "(GitHub.com, HTTPS, Login with a web browser), puis colle le code dans la page web."
  gh auth login --hostname github.com --git-protocol https --web || stop "Connexion GitHub échouée."
fi
gh auth setup-git >/dev/null 2>&1
if [ -d "$DOSSIER_PROJET/.git" ]; then
  vert "Projet déjà présent dans $DOSSIER_PROJET"
else
  mkdir -p "$HOME/Projets"
  gh repo clone "$DEPOT" "$DOSSIER_PROJET" \
    || stop "Impossible de récupérer le projet. As-tu accepté l'invitation GitHub d'Antho au dépôt $DEPOT ?"
  vert "Projet récupéré dans $DOSSIER_PROJET"
fi

echo ""
echo "=============================================================="
vert "Outils installés."
echo " Étape suivante : ouvre Claude Code dans le dossier du projet :"
echo ""
echo "     cd ~/Projets/meteofactory && claude"
echo ""
echo " puis colle le contenu du fichier PROMPT-CLAUDE-CODE.md"
echo "=============================================================="
