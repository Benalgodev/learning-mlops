#!/usr/bin/env bash
# Copie le TP MLOps (01-intro) dans TON dépôt learning-mlops, puis installe et exécute tout.
# À lancer dans le terminal d'un Codespace ouvert sur ton propre dépôt learning-mlops :
#   curl -sL https://raw.githubusercontent.com/Benalgodev/learning-mlops/main/scripts/bootstrap.sh | bash
set -euo pipefail

SOURCE="https://github.com/Benalgodev/learning-mlops/archive/refs/heads/main.tar.gz"

cd "$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Lance ce script dans ton dépôt learning-mlops (Codespace)."; exit 1; }
ORIGIN="$(git remote get-url origin)"
echo "Dépôt cible : $ORIGIN"
case "$ORIGIN" in
  *Benalgodev/learning-mlops*) echo "Ce script est fait pour TON dépôt, pas celui de Benalgodev."; exit 1 ;;
esac

echo "=================== Copie des fichiers du TP"
TMP="$(mktemp -d)"
curl -sL "$SOURCE" | tar xz -C "$TMP" --strip-components=1
rm -f "$TMP/scripts/bootstrap.sh"
cp -a "$TMP"/. .
rm -rf "$TMP"

git add -A
if ! git diff --cached --quiet; then
  git commit -m "Ajoute les TP du chapitre 01-intro (MLOps)"
  git push
fi

echo "=================== Installation et exécution (labs 02/03, notebooks 04/05)"
bash scripts/codespace_setup.sh
