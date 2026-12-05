# Portal INOVATECH — GitHub Pages

Portal institucional e área da residência: https://inovatech-ifpi.github.io/portal/

## Overview (English)

Open-source bilingual (PT/EN) institutional portal and residency hub for **INOVATECH** — the Technological Residency in Applied Software Engineering at the **Federal Institute of Piauí (IFPI, Campus Teresina Central)** in partnership with **Piauí Gov Tech**.

- **Live site:** https://inovatech-ifpi.github.io/portal/
- **Stack:** Jekyll (GitHub Pages), data-driven YAML (`_data/portal.yml`, `_data/idiomas.yml`), containerized local preview (`dev/Containerfile`), and automated CI checks in Ruby/Nokogiri (`scripts/check_portal.rb`, `scripts/check_site.rb`) validating canonical data, bilingual parity, local links, anchors, WebP images, and metadata.
- **Purpose:** Serves both as the public showcase for student-resident cohorts building public-interest digital solutions and as an open, CI-verified reference repository for Git, pull-request reviews, and accessible static-site engineering.
- **License:** MIT (see [`LICENSE`](LICENSE); third-party icon credits below).

---

- **Conteúdo:** páginas Markdown na raiz e templates em `templates/`.
- **Layouts:** `hub.html` para a vitrine PT/EN; `default.html` e `page.html` para as páginas da Residência. Os dois usam o mesmo cabeçalho e rodapé (`_includes/hub-header.html` e `hub-footer.html`); a Residência acrescenta a subnavegação em abas, definida em `_data/navegacao.yml`.
- **Dados canônicos:** `_data/portal.yml` concentra semana, marcos, projetos, tecnologias, contagens, recortes dos indicadores, contatos institucionais e prazos. `_data/idiomas.yml` contém textos da interface; `_data/squads.yml` relaciona equipes, fotos e texto alternativo; `_data/imagens.yml` é gerado e não se edita à mão.
- **Editar:** prepare a mudança em branch e abra um PR. A integração na `main` republica o site; revise o preview antes do merge.
- **Rotina de sexta:** atualizar semana, sprint e prazos em `_data/portal.yml`. Os componentes compartilham esses fatos; não duplicar contagens ou links da sprint vigente nos layouts.
- **Verificação:** execute `ruby scripts/check_portal.rb` antes de publicar. Mudou de visual? Siga o [guia de estilo](#guia-de-estilo).
- **REGRA:** este repositório é **PÚBLICO**. Não publicar dados pessoais de beneficiários, conteúdo avaliativo ou documentação operacional restrita. Utilizar apenas materiais e canais institucionais autorizados; registrar decisões de autorização na operação privada.

Não existe conteúdo compilado ou minificado como fonte editorial. O portal usa
Jekyll para aplicar o mesmo layout a todas as páginas.

## Validar e revisar

```bash
bash scripts/otimizar-imagens.sh   # só se entrou ou mudou alguma imagem
ruby scripts/check_portal.rb
jekyll build --destination /tmp/inovatech-portal-preview
ruby scripts/check_site.rb /tmp/inovatech-portal-preview
```

Sem Ruby/Jekyll instalados, use os scripts em contêiner (podman, ou `PORTAL_ENGINE=docker`),
que usam a imagem de `dev/Containerfile` com a gem `github-pages`:

```bash
bash scripts/servir.sh        # http://localhost:4000/portal/ com recarga automática
bash scripts/checar.sh        # mesmas verificações do CI
```

Alternativa avulsa:
`docker run --rm -v "$PWD":/srv/jekyll -v /tmp/preview:/out jekyll/jekyll:3.8 jekyll build -d /out/portal --baseurl /portal`.

A última verificação usa Nokogiri e valida o HTML compilado: destinos locais,
âncoras, imagens e metadados. O workflow do PR executa as verificações e
disponibiliza o artefato `portal-preview`, sem publicar a branch.

Confira também menu, teclado e as larguras em volta dos pontos de quebra: 375, 640/641,
1023/1024, 1199/1200 e 1440 pixels. A compilação e as capturas são artefatos de QA; não entram como
fontes editoriais. A metodologia dos indicadores está em `/evidencias/` e
`/en/evidencias/`. Implantação e marcos técnicos não certificam transferência
documental concluída.

## Guia de estilo

Resumo das decisões da auditoria de design de outubro/2026. Vale para qualquer mudança visual,
no hub ou na Residência.

### Cores e fontes

Ficam **só** no `:root` de `assets/css/base.css`. Nada de hexadecimal novo espalhado: se faltar
uma cor, ela entra como token, com nome em português e contraste conferido.

| Token | Uso | Contraste |
|---|---|---|
| `--azul` `#263982` | cor da marca: links, botões, kickers, números | 9,8:1 sobre `--papel` |
| `--azul-escuro` `#162459` | faixas escuras, subnavegação, hover de botão | branco 14,7:1 |
| `--azul-claro` `#edf2f9` | fundos de destaque claros | `--azul` 9,4:1 |
| `--azul-luz` `#b8c6f2` | texto e detalhes **sobre fundo escuro** | 8,7:1 sobre `--azul-escuro`; **1,7:1 sobre branco — nunca como texto em fundo claro** |
| `--rodape` `#080f26` | fundo do rodapé | `--azul-luz` 11,2:1 |
| `--papel` / `--superficie` | fundo da página / cartões | — |
| `--texto` / `--texto-2` / `--texto-3` | títulos / corpo / legendas | 16,6 / 8,3 / 5,9:1 sobre `--papel` |
| `--linha` / `--linha-forte` | bordas e divisórias | decorativo |
| `--alerta` / `--alerta-claro` | avisos | 4,8:1 |
| `--foco` | contorno de foco do teclado | — |
| `--vidro-fundo` / `--vidro-desfoque` | vidro fosco sobre imagem ou conteúdo | texto `--texto` ≥ 8:1 sobre as fotos da home |

Tipografia: `--fonte-titulo` (Montserrat 800) em títulos, `--fonte-corpo` (Plus Jakarta Sans) no
texto e `--fonte-mono` (IBM Plex Mono) **só** para dados, datas e códigos. Verde, mono em menus e
Space Grotesk são da linguagem antiga e não voltam.

### Camadas de CSS

`assets/css/` tem quatro arquivos, carregados na ordem de `_data/estilos.yml`:
`base.css` (tokens, tipografia, tabelas), `hub.css` (cabeçalho, home, rodapé),
`showroom.css` (portfólio) e `residencia.css` (páginas operacionais). Cada regra vai na camada
do componente; uma regra nova não deve depender de vir "depois" para funcionar.

### Pontos de quebra

Três larguras, sempre com `max-width`: **640px** (celular), **1023px** (tablet: grades viram
coluna, setas do método e do carrossel saem) e **1199px** (o menu vira painel). A única exceção é
`1359px`, em que as setas do carrossel entram no card por falta de margem. Não crie largura nova:
encaixe a regra numa dessas.

### Componentes de página

- **Seção da home:** `section.hub-section > .hub-container`, aberta pelo include
  `secao-cabecalho.html` (`h2.hub-section-title` com o nome da seção, igual ao item de menu;
  `p.hub-section-subtitle` e `p.hub-section-lead` opcionais). O `id` passado ao include é o alvo
  do `aria-labelledby` da seção. Ordem: Soluções → Impacto → Como trabalhamos → Pessoas →
  Cooperação → Canais.
- **Conteúdo da home:** textos em `_data/idiomas.yml`; projetos, impactos (`impacts`, um item por
  slide do carrossel), parceiros e contatos em `_data/portal.yml`. Números como residentes e
  orçamento vêm de `facts` e não se repetem em texto.
- **Header:** faixa no topo; ao rolar, o script do rodapé põe `.is-floating` e ele vira cartão
  flutuante com vidro fosco, sem mudar de altura.
- **Links de ação:** `a.hub-card-link` ("Ver estudo de caso →") e `a.hub-btn`. Menu e rótulos
  saem de `_data/navegacao.yml` e `_data/idiomas.yml` — toda chave nova existe em PT **e** EN.
- **Vidro fosco** (etiquetas e barras sobre imagem, header flutuante): `background: var(--vidro-fundo)`
  com `backdrop-filter: var(--vidro-desfoque)` (e o prefixo `-webkit-`).
- **Carrossel:** `.hub-carousel > .hub-carousel-track > .hub-carousel-slide`. Setas, pontos e
  `data-carousel` só entram com mais de um item; o script em `hub-footer.html` liga os controles.
- **Ícones:** SVG de traço com `aria-hidden="true"`, copiados da [Lucide](https://lucide.dev)
  (pacote `lucide-static`). Todos ficam em `_data/icones.yml` e entram com
  `{% include icone.html nome="arrow-right" %}` (`class` para o tamanho, `traco` para a espessura). Ícone novo entra na lista de "Créditos" no fim
  deste arquivo. Setas em texto (→, ↓) não entram em botões nem links da home. Emoji
  não entra em menu, cabeçalho, rodapé nem layouts (o `check_portal.rb` acusa).

### Imagens

1. Coloque o JPG/PNG em `assets/img/` (até 450 KB).
2. Rode `bash scripts/otimizar-imagens.sh` (usa `cwebp` + `sips` no macOS ou ImageMagick no Linux; `--tudo` refaz todas).
3. Use o include, nunca `<img>` direto nem `![]()`:
   `{% include imagem.html src="/assets/img/pasta/foto.jpg" alt="Descrição do que se vê" sizes="(min-width: 1100px) 570px, 90vw" %}`.
4. `alt` descreve o que aparece, sem nomes de pessoas; imagem decorativa usa `alt=""`.

### Acessibilidade

- Contraste mínimo de 4,5:1 (3:1 para texto ≥ 24 px); confira texto sobre foto ou gradiente nas
  duas pontas. Verificadores automáticos (axe, Lighthouse) não decidem texto sobre imagem: meça
  à mão o pior trecho do fundo.
- Links e botões soltos com área de toque de 44 × 44 px.
- `aria-label` só em elemento com papel (`button`, `nav`, `section`, `role="group"`…); em `<div>`
  comum o leitor de tela ignora.
- Teste com teclado (Tab, Enter, Esc no menu, no seletor de idioma e no lightbox) e a 375, 1024,
  1199 e 1440 px, em PT e EN. O menu completo aparece a partir de 1200 px; abaixo disso vira painel.

### O que não fazer

- `!important` novo (os únicos aceitos são os de `prefers-reduced-motion` e `[hidden]`).
- Corrigir visual acrescentando regra no fim do arquivo para "ganhar" da anterior — ajuste a
  regra original.
- Repetir número, contato ou link da sprint em layout: tudo vem de `_data/portal.yml`.
- Publicar dado pessoal, avaliação ou detalhe operacional do SPIA Maestro (repositório público).

> **Dica:** se o `check_site.rb` passar rápido demais num terminal com locale ASCII, confira a
> versão do script — ele força UTF-8 e falha se alguma página chegar vazia ao parse.

## Licença

O código-fonte, templates, scripts de validação e documentação deste repositório são distribuídos sob a licença **MIT** (consulte o arquivo [`LICENSE`](LICENSE)). Marcas institucionais dos parceiros pertencem aos respectivos titulares e os ícones seguem os créditos abaixo.

## Créditos

Ícones de `_data/icones.yml`, vindos da [Lucide](https://lucide.dev): `handshake`, `sprout`,
`piggy-bank`, `rocket`, `rotate-cw`, `languages`, `search`, `code`, `chevron-left`, `chevron-right`,
`arrow-right`, `arrow-down` e `x`, sob a licença ISC:

> Copyright (c) 2026 Lucide Icons and Contributors
>
> Permission to use, copy, modify, and/or distribute this software for any purpose with or
> without fee is hereby granted, provided that the above copyright notice and this permission
> notice appear in all copies.
>
> THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS
> SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE
> AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
> WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT,
> NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR
> PERFORMANCE OF THIS SOFTWARE.

`search`, `code`, `chevron-left`, `chevron-right`, `arrow-right`, `arrow-down` e `x` derivam do
projeto Feather e também seguem a licença MIT:

> The MIT License (MIT)
>
> Copyright (c) 2013-present Cole Bemis
>
> Permission is hereby granted, free of charge, to any person obtaining a copy of this software
> and associated documentation files (the "Software"), to deal in the Software without
> restriction, including without limitation the rights to use, copy, modify, merge, publish,
> distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the
> Software is furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all copies or
> substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING
> BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
> NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM,
> DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
> OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
