#!/bin/bash
# Aplica la capa visual MAECA ONE a MAECA Proyectos (solo pruebas, solo paginas). Uso: aplicar.sh <one.css>
set -euo pipefail
CSS=$1; P=maeca-app-pruebas; D=$HOME/maeca-app; U=https://$P.web.app
cd "$D/public"
grep -q 'Capa MAECA ONE' estilo.css && { echo "Ya aplicada en la carpeta"; exit 1; }
pgrep -af 'firebase.* deploy' && { echo "ALTO: hay otra publicacion en curso"; exit 1; }
for f in *.html *.js *.css img/*; do
  r=$f; [ "$f" = index.html ] && r=
  curl -sfL "$U/$r" | cmp -s - "$f" || { echo "ALTO: $f no coincide con lo publicado"; exit 1; }
done
echo "Carpeta igual a lo publicado"
B=$HOME/respaldo-estilo-$(date +%H%M%S); cp -r "$D/public" "$B"; echo "Copia: $B"
{ echo; cat "$CSS"; } >> estilo.css
sed -i 's/Hanken+Grotesk:wght@400;500;600/Nunito+Sans:wght@400;600;700;800/' *.html
grep -c 'Nunito+Sans' *.html
[ "${2:-}" = --publicar ] || { echo "Sin publicar"; exit 0; }
cd "$D"; firebase deploy --only hosting --project $P --non-interactive 2>&1 | grep -E 'release|complete|rror' || true
for f in estilo.css app.js proyecto.js submittals.js; do curl -sfL "$U/$f" | cmp -s - public/$f && echo "en linea $f" || echo "DISTINTO $f"; done
echo LISTO
