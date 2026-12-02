# 020 — Controle da ETE/ETA: lançamento e pendências

| | |
|---|---|
| **Status** | em andamento |
| **Fase** | 2 ([roadmap](../../docs/05-roadmap.md)) |
| **Requisitos** | RF-AMB-07 (parte: lançamento e pendências) |
| **Depende de** | 017 (estações, dias da ETA e parâmetros), 014 (tela de lançamento de ruídos), 015 (Painel) |
| **Wireframe** | [protótipos](prototypes/) (a aprovar): módulo, Painel e três estados da tela de lançamento |

## Objetivo

O usuário lança as medições de cada estação de ETE e ETA numa tela própria (um valor por parâmetro, com o valor anterior e aviso de faixa), e vê a situação de cada estação no módulo Ambiental e no Painel, com "Lançar" abrindo a estação no período pendente. A ETA só cobra nos dias de medição que valiam; estação desativada não cobra.

Implementação: comece pelo [plano técnico](plan.md).

## Escopo

- Pendências por estação: uma linha por estação, com os dias da ETA respeitados por vigência (`TreatmentStation.chargesOn`); estação desativada ou excluída não cobra; atraso sem limite de dias (C31).
- Tela de lançamento da estação: ETE semanal, quinzenal ou mensal e ETA diária; valores com até duas casas, não negativos, aviso de faixa, "sem medição", descartar alterações; na ETA, navegação dia a dia e aviso "Sem medição prevista" nos dias não marcados (lançamento opcional, C31).
- Módulo Ambiental: uma linha por estação ativa com a situação, mais "Estações e parâmetros" para o cadastro.
- Painel: pendências de ETE/ETA, uma linha por estação, com "Lançar".
- Andaime compartilhado entre a tela de ruídos e a de estações (a generalização adiada na 016, decidida no plano).
- Sem mudança de schema.

## Fora de escopo

- Notificações de medição (task 021).
- Resíduos continuam com a tela própria (dois valores por linha).
- Exportação (task 018).
- Lançar em estação desativada (a tela avisa e aponta para o cadastro).

## Critérios de aceite

- [ ] Pendências por estação: grupo por estação; ETA só cobra nos dias marcados da vigência de cada dia; desativada ou excluída não cobra; parcial continua pendente; sem limite de atraso.
- [ ] Validação: valor não negativo (domínio e campo), até seis dígitos inteiros e duas casas; faixa só avisa (com até duas casas); texto inválido recusado.
- [ ] Tela da ETE: semanal, quinzenal e mensal; salvar, apagar, "sem medição" por parâmetro e no período, anterior, descartar alterações, navegação sem passar do período atual.
- [ ] Tela da ETA: dia a dia; dia sem medição prevista avisa e aceita lançamento sem cobrar; ação da faixa abre os parâmetros da estação.
- [ ] Módulo Ambiental: uma linha por estação (situação certa e "Lançar" no período mais antigo) e caminho para o cadastro; sem estações, a linha "ETE e ETA" de hoje.
- [ ] Painel: linhas por estação, "Lançar" abre a estação no período, voltar retorna ao Painel.
- [ ] Ruídos usam o mesmo andaime sem mudança de comportamento (testes de ruídos verdes); sem estouro com fonte 2,0.
- [ ] Verificado no emulador sem perder dados de teste.
- [ ] `dart format .`, `flutter analyze` e `flutter test` sem erros

## Links

- [Plano técnico](plan.md) · [Journal](journal.md) · [Protótipos](prototypes/)
