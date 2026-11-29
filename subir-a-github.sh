#!/usr/bin/env bash
# Sube todos los cambios locales de SKILLS al repo público en GitHub.
set -euo pipefail
cd "$(dirname "$0")"

MSG="${1:-Actualizar SKILLS desde local}"

git add -A
if git diff --cached --quiet; then
  echo "No hay cambios nuevos que subir."
  exit 0
fi

git commit -m "$MSG"
git push origin HEAD
echo
echo "Listo. Ya está en: https://github.com/vcharaoficial-coder/imagenes-de-prueba"
git status -sb
