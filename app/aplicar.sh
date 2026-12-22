#!/bin/bash
# Pone el diseno MAECA ONE (ingreso + interior) en MAECA Proyectos. Solo paginas: no toca reglas, usuarios ni datos.
# Uso: aplicar.sh <carpeta en ~> <proyecto de Firebase> [--publicar]
set -euo pipefail
K=$(cd "$(dirname "$0")" && pwd); D=$HOME/$1; P=$2; U=https://$P.web.app
cd "$D/public"
pgrep -af 'firebase.* deploy' && { echo "ALTO: hay otra publicacion en curso"; exit 1; }
N=0
for f in $(find . -type f -not -name '.*' | sed 's|^\./||'); do
  r=$f; [ "$f" = index.html ] && r=
  curl -sfL "$U/$r" | cmp -s - "$f" || { echo "ALTO: $f no coincide con lo publicado"; exit 1; }
  N=$((N+1))
done
echo "$P: $N archivos iguales a lo publicado"
B=$HOME/respaldo-$1-$(date +%H%M%S); cp -r "$D/public" "$B"; echo "Copia: $B"
python3 "$K/ingreso.py" index.html
sed -i 's/Hanken+Grotesk:wght@400;500;600/Nunito+Sans:wght@400;600;700;800/' ./*.html
python3 - "$K/one.css" <<'P'
import sys
s=open('estilo.css',encoding='utf8').read().split('/* === Capa MAECA ONE')[0].rstrip()
t=s.split('/* Acceso con el sistema visual de MAECA ONE')
if len(t)>1:
    import os
    base=open(os.path.expanduser('~/respaldo-estilo-173408/estilo.css'),encoding='utf8').read().rstrip()
    assert t[0].rstrip()==base, 'La base cambio: no se toca'
    s=base
open('estilo.css','w',encoding='utf8').write(s+'\n\n'+open(sys.argv[1],encoding='utf8').read())
P
diff -rq "$B" . || true
[ "${3:-}" = --publicar ] || { echo "Sin publicar"; exit 0; }
cd "$D"; firebase deploy --only hosting --project "$P" --non-interactive 2>&1 | grep -E 'release|omplete|rror' || true
for f in estilo.css app.js proyecto.js; do curl -sfL "$U/$f" | cmp -s - "public/$f" && echo "en linea $f" || echo "DISTINTO $f"; done
echo LISTO
