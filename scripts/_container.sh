# Funções compartilhadas por servir.sh e checar.sh. Não executar direto.
# Usa podman (ou docker, via PORTAL_ENGINE=docker) com a imagem descrita em dev/Containerfile.

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENGINE="${PORTAL_ENGINE:-podman}"
IMAGEM="localhost/portal-jekyll:dev"

command -v "$ENGINE" >/dev/null || { echo "ERRO: $ENGINE não encontrado" >&2; exit 1; }

garantir_imagem() {
  if ! "$ENGINE" image exists "$IMAGEM" 2>/dev/null; then
    echo "Construindo a imagem $IMAGEM (só na primeira vez, leva alguns minutos)…" >&2
    "$ENGINE" build -t "$IMAGEM" -f "$RAIZ/dev/Containerfile" "$RAIZ/dev" >&2
  fi
}

# Roda um comando no contêiner com o repositório montado em /srv/portal.
# --userns=keep-id faz _site/ e .jekyll-cache/ pertencerem ao seu usuário. :z (minúsculo) é para o
# SELinux: rótulo compartilhado, para checar.sh rodar com servir.sh ligado. Com :Z (privado), cada
# contêiner novo tomava o repositório para si e o servidor passava a responder "not found".
no_container() {
  garantir_imagem
  local extra=()
  if [[ "$ENGINE" == "podman" ]]; then extra+=(--userns=keep-id); fi
  "$ENGINE" run --rm "${extra[@]}" "${PORTAL_RUN_ARGS[@]}" \
    -e HOME=/tmp -e JEKYLL_ENV="${JEKYLL_ENV:-development}" \
    -v "$RAIZ":/srv/portal:z -w /srv/portal \
    "$IMAGEM" "$@"
}
