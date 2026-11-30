---
layout: page
title: "Sprint E6 — fechamento de 2026 e uso assistido"
permalink: /sprint-e6/
kicker: "// fase 2 · evolução contínua"
nav_icon: "▶"
nav_title: "Sprint E6"
---

{% assign sprint_weeks = site.data.portal.weeks | where: "link", "/sprint-e6/" %}
{% assign sprint_milestone = site.data.portal.milestones | where: "code", "E6" | first %}
{% for week in sprint_weeks %}
Semana {{ week.number }} — **{{ week.period }}/2026**{% unless forloop.last %} · {% endunless %}
{% endfor %}

Review da Sprint E6 — **sexta-feira, {{ sprint_milestone.date }}**

A Sprint E6 (**30/11 a 11/12**) é a última sprint cheia de 2026 antes do recesso de janeiro. O foco é consolidar os incrementos em produção no SGAE, no Projeto Flix e no Conecta CATCE, apoiar o início de uso assistido em dezembro junto aos setores demandantes e avançar na transferência documental de cada sistema.

A frente **Caderneta TEA (D12)** segue calendário paralelo em seu repositório próprio, articulando os levantamentos técnicos e a etapa de validação clínica.

Os guias da [E1]({{ '/sprint-e1/' | relative_url }}), da [E2]({{ '/sprint-e2/' | relative_url }}) e da [E3]({{ '/sprint-e3/' | relative_url }}) permanecem disponíveis para consulta.

## Planejamento e compromisso na Sprint E6

Cada equipe organiza suas entregas no próprio repositório usando o milestone **Sprint E6 — 30/11 a 11/12**:

1. **Migrar o carry-over real e fechar marcos vencidos.** Revisar as issues que ficaram abertas na E5, vincular ao milestone **Sprint E6 — 30/11 a 11/12** apenas o que segue ativo e encerrar cards já entregues com PR integrado.
2. **Definir o objetivo em uma frase verificável e escopo enxuto.** Selecionar de **2 a 4 itens** priorizados com o setor demandante, priorizando estabilidade para uso em dezembro e pendências de transferência.
3. **Registrar responsáveis e critérios de aceite.** Cada issue deve mostrar o resultado esperado, como verificar a conclusão e quem conduz a revisão.
4. **Validar em produção no IFPI.** Integrar um PR não comprova que a alteração está operando no ambiente alvo; registrar a evidência na própria issue.
5. **Manter o registro no GitHub.** Objetivo, responsáveis, evidências e impedimentos ficam nas issues do squad; o grupo de mensagens é usado para avisos rápidos.

## Transferência e uso assistido em dezembro

Pendências de transferência documental continuam acompanhadas até o fechamento com evidências no repositório (responsável pela manutenção, runbook, rollback testado e termo assinado). O que depender de nomeação institucional, assinatura, publicação em loja ou liberação de infraestrutura deve ser encaminhado ao instrutor com responsável pela cobrança e data de retorno.

## Ritmo da sprint

| Momento | O que acontece |
|---|---|
| Segunda-feira (30/11) | Abertura da Sprint E6: alinhamento do backlog, migração de carry-over para o milestone E6 e definição de responsáveis |
| Quarta-feira (02/12) | Checkpoint de integração e cobrança externa de dependências (DTI, lojas e terceiros) |
| Sexta da primeira semana (04/12) | Resultado parcial com evidências, bloqueios e atualização do acompanhamento |
| Segunda semana (07 a 11/12) | Validação com o demandante, implantação em produção e atualização de documentação |
| Sexta de fechamento (11/12) | Review em produção, retrospectiva e registro de encerramento de 2026 |

## Critério de pronto

- incremento **em produção no IFPI**, validado e com evidência na issue;
- **README/runbook atualizados**, incluindo operação e retorno à versão anterior;
- credenciais fora do repositório e dados pessoais fora das demonstrações;
- pendências registradas como **issues com responsável e próximo passo**;
- retrospectiva curta sobre o que funcionou e o que fica planejado para a retomada pós-recesso.

Se houver bloqueio de implantação, registre o que foi validado, o que falta e quem precisa agir. Mesmo sem entrega em produção, o resultado da semana deve ser comunicado.
