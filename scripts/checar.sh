#!/usr/bin/env bash
# Roda as mesmas verificações do CI (portal-check.yml) no contêiner, com a configuração de
# produção (sem protótipos): check_portal.rb → jekyll build → check_site.rb.
# Uso: bash scripts/checar.sh
set -euo pipefail
source "$(dirname "$0")/_container.sh"

PORTAL_RUN_ARGS=()
# Roda as três etapas mesmo que uma falhe, para não esconder erros; sai com falha se alguma falhou.
JEKYLL_ENV=production no_container bash -c '
  falhas=0
  echo "== check_portal.rb"; ruby scripts/check_portal.rb || falhas=1
  echo "== jekyll build"
  if jekyll build --quiet --destination /tmp/site; then
    echo "== check_site.rb"; ruby scripts/check_site.rb /tmp/site || falhas=1
  else
    falhas=1
  fi
  exit $falhas
'
