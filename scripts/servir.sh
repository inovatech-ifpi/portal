#!/usr/bin/env bash
# Servidor local com recarga automática: salve um arquivo e o navegador atualiza.
#   Portal: http://localhost:4000/portal/
# Uso: bash scripts/servir.sh   (Ctrl+C para parar)
set -euo pipefail
source "$(dirname "$0")/_container.sh"

PORTAL_RUN_ARGS=(-p 4000:4000 -p 35729:35729)
[[ -t 0 ]] && PORTAL_RUN_ARGS=(-it "${PORTAL_RUN_ARGS[@]}")
echo "Portal em http://localhost:4000/portal/" >&2
# Sem --incremental: ele ignora mudanças em _data/ e _includes/.
no_container jekyll serve \
  --host 0.0.0.0 --livereload --force_polling
