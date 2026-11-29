#!/usr/bin/env bash
# Gera versões WebP (480, 960 e 1600 px, sem ampliar) de cada JPG/PNG em assets/img
# e registra larguras e alturas em _data/imagens.yml, usado por _includes/imagem.html.
#
# Requisitos: cwebp + sips (macOS) ou ImageMagick (Linux).
# Uso: bash scripts/otimizar-imagens.sh [--tudo]
# Rode sempre que adicionar ou trocar uma imagem; versione o que for gerado.
# Sem --tudo, só refaz imagens novas ou alteradas no git, ou com WebP faltando.
set -euo pipefail
export LC_ALL=C

cd "$(dirname "$0")/.."

if command -v cwebp >/dev/null && command -v sips >/dev/null; then
  MODO=cwebp
elif command -v magick >/dev/null; then
  MODO=magick
else
  echo "ERRO: instale cwebp e sips (macOS) ou ImageMagick (Linux)"; exit 1
fi

ORIGEM="assets/img"
DESTINO="assets/img/otimizadas"
DADOS="_data/imagens.yml"
LARGURAS=(480 960 1600)
TUDO=0
if [[ "${1:-}" == "--tudo" ]]; then TUDO=1; fi
ESPERADOS="$(mktemp)"
trap 'rm -f "$ESPERADOS"' EXIT

dimensoes() {
  if [[ "$MODO" == cwebp ]]; then
    echo "$(sips -g pixelWidth "$1" | awk '/pixelWidth/ {print $2}') $(sips -g pixelHeight "$1" | awk '/pixelHeight/ {print $2}')"
  else
    magick identify -format '%w %h\n' "$1[0]"
  fi
}

gerar_webp() {
  local arquivo="$1" largura="$2" saida="$3"
  if [[ "$MODO" == cwebp ]]; then
    case "$arquivo" in
      *.png|*.PNG) cwebp -quiet -q 90 -alpha_q 100 -resize "$largura" 0 "$arquivo" -o "$saida" ;;
      *) cwebp -quiet -q 76 -m 6 -resize "$largura" 0 "$arquivo" -o "$saida" ;;
    esac
  else
    case "$arquivo" in
      *.png|*.PNG) magick "$arquivo" -resize "${largura}x" -quality 90 -define webp:alpha-quality=100 "$saida" ;;
      *) magick "$arquivo" -resize "${largura}x" -quality 76 -define webp:method=6 "$saida" ;;
    esac
  fi
}

mkdir -p "$DESTINO"
refeitas=0

{
  echo "# Gerado por scripts/otimizar-imagens.sh — não editar à mão."
  while read -r arquivo; do
    rel="${arquivo#"$ORIGEM"/}"
    base="${rel%.*}"
    read -r largura altura < <(dimensoes "$arquivo")

    alvos=()
    for w in "${LARGURAS[@]}"; do
      if (( w < largura )); then alvos+=("$w"); fi
    done
    alvos+=("$(( largura < 1600 ? largura : 1600 ))")
    mapfile -t alvos < <(printf '%s\n' "${alvos[@]}" | sort -nu)

    atualizada=$(( ! TUDO ))
    if [[ -n "$(git status --porcelain -- "$arquivo")" ]]; then atualizada=0; fi
    for w in "${alvos[@]}"; do
      if [[ ! -f "$DESTINO/$base-$w.webp" ]]; then atualizada=0; fi
    done
    if (( ! atualizada )); then
      rm -f "$DESTINO/$base"-[0-9]*.webp
      mkdir -p "$(dirname "$DESTINO/$base")"
      for w in "${alvos[@]}"; do gerar_webp "$arquivo" "$w" "$DESTINO/$base-$w.webp"; done
      refeitas=$((refeitas + 1))
    fi

    echo "/$arquivo:"
    echo "  width: $largura"
    echo "  height: $altura"
    echo "  webp:"
    for w in "${alvos[@]}"; do
      echo "$DESTINO/$base-$w.webp" >> "$ESPERADOS"
      echo "  - w: $w"
      echo "    src: /$DESTINO/$base-$w.webp"
    done
  done < <(find "$ORIGEM" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) -not -path "$DESTINO/*" | sort)
  echo "$refeitas" > "$ESPERADOS.n"
} > "$DADOS"

find "$DESTINO" -name '*.webp' | sort | comm -23 - <(sort "$ESPERADOS") | xargs -r rm -f
find "$DESTINO" -type d -empty -delete

echo "OK: $(cat "$ESPERADOS.n") imagem(ns) refeita(s) com $MODO; $(find "$DESTINO" -name '*.webp' | wc -l | tr -d ' ') WebP em $DESTINO; registro em $DADOS"
rm -f "$ESPERADOS.n"
