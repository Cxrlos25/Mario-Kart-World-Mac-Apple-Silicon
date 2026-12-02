#!/bin/bash
set -euo pipefail

ID="0400C3F00006E000"
ENV="$HOME/Library/Application Support/nxnative/$ID/env.txt"

echo "Mario Kart World - aplicar configuracion probada"
echo "Cierra Mario Kart World antes de continuar."

if [[ ! -f "$ENV" ]]; then
  echo "No se encontro:"
  echo "$ENV"
  echo "Abre Hermit y prepara/inicia el perfil de Mario Kart World una vez."
  echo "Despues cierra el juego y vuelve a ejecutar este script."
  exit 1
fi

STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$ENV.backup-$STAMP"
cp -p "$ENV" "$BACKUP"

python3 - "$ENV" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
lines = path.read_text().splitlines()
settings = {
    "DM_RENDER_SCALE": "0.625",
    "DM_OPMODE": "0",
    "DM_NVN_ENC_THREAD": "1",
    "DM_NVN_SKIP_FS": "1",
}
keys = set(settings)
lines = [line for line in lines if line.partition("=")[0].strip() not in keys]
lines.extend(f"{key}={value}" for key, value in settings.items())
path.write_text("\n".join(lines) + "\n")
PY

echo
echo "Configuracion aplicada:"
grep -E '^DM_(RENDER_SCALE|OPMODE|NVN_ENC_THREAD|NVN_SKIP_FS)=' "$ENV"
echo
echo "Copia de seguridad:"
echo "$BACKUP"
echo "Abre Mario Kart World desde Hermit."
