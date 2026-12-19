#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"
chmod +x ./*.sh

echo "== 1/3 Cadastro CLI (formulario + timer) =="
bash ./01_cadastro_cli.sh

echo "== 2/3 Dependencias + FAQ dinamico =="
bash ./02_instalar_deps.sh

echo "== 3/3 Launcher sem Python =="
bash ./03_launcher_sem_python.sh

echo "Instalacao concluida. Consulte FAQ_GERADO.md e README.md."
