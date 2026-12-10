#!/usr/bin/env bash
export PATH="/mingw64/bin:/usr/bin:$PATH"
set -euo pipefail
cd "$(dirname "$0")"
rama=feature/responsive-layout
url=https://github.com/MariaCeli382/Huella_GitHub.git
mostrar_git() {
  printf '$ git'
  printf ' %s' "$@"
  printf '\n'
  git --no-pager "$@"
}
if [[ ! -d copia-actividad6 ]]; then
  mostrar_git clone -b "$rama" actividad6.bundle copia-actividad6
fi
cd copia-actividad6
[[ -d .git ]] || { echo 'Falta la copia de Git. Extrae el ZIP en una carpeta nueva.'; exit 1; }
case "$(git config --get remote.origin.url)" in
  *actividad6.bundle) git remote set-url origin "$url" ;;
  "$url") ;;
  *) echo 'La carpeta corresponde a otro repositorio.'; exit 1 ;;
esac
mostrar_git switch "$rama"
if ! git cat-file -e HEAD:actividad6/PRUEBAS.md 2>/dev/null; then
  echo 'Escribe tus datos de autora. El correo de commits sera publico.'
  read -r -p 'Nombre completo: ' autora
  read -r -p 'Correo de commits de GitHub (puedes usar tu correo noreply): ' correo
  read -r -p 'Describe que observaste al cambiar de escritorio a movil con F12: ' prueba
  if [[ "$autora" == *".sh"* || "$autora" != *" "* || "$correo" != *@*.* || ${#prueba} -lt 15 ]]; then
    echo 'Revisa tu nombre, correo y descripcion de la prueba. Ejecuta de nuevo.'
    exit 1
  fi
  git config --local user.name "$autora"
  git config --local user.email "$correo"
  cp ../actividad6/{index.html,reportar.html,rescates.html,style.css,app.js,README.md} actividad6/
  printf '# Prueba de diseño adaptable\n\n%s\n' "$prueba" > actividad6/PRUEBAS.md
  mostrar_git add -- actividad6/index.html actividad6/reportar.html actividad6/rescates.html actividad6/style.css actividad6/app.js actividad6/README.md actividad6/PRUEBAS.md
  mostrar_git status --short --branch
  mostrar_git commit -m "Documenta la comprobación del diseño adaptable en el navegador" -- actividad6
fi
mostrar_git log --oneline --decorate -4
read -r -p 'CAPTURA 1. Guarda la terminal con el commit. Pulsa Enter para publicar en MariaCeli382/Huella_GitHub. ' respuesta
mostrar_git remote get-url origin
mostrar_git push -u origin "$rama"
mostrar_git ls-remote --heads origin "$rama"
[[ "$(git rev-parse HEAD)" == "$(git ls-remote --heads origin "$rama" | cut -f1)" ]] || { echo 'Verifica el commit remoto.'; exit 1; }
echo 'Publicacion verificada en https://github.com/MariaCeli382/Huella_GitHub/tree/feature/responsive-layout/actividad6'
read -r -p 'CAPTURA 2. Guarda la terminal con git push y el resultado. Pulsa Enter para terminar. ' respuesta
