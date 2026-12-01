# 017 — Controle da ETE/ETA: estações e parâmetros

| | |
|---|---|
| **Status** | concluída |
| **Fase** | 2 ([roadmap](../../docs/05-roadmap.md)) |
| **Requisitos** | RF-AMB-07 (parte: estações e parâmetros) |
| **Depende de** | 013 (base de medições), 016 (modelo de telas de cadastro) |
| **Wireframe** | [Estacoes](../../docs/design/wireframes/Estacoes.dc.html), [EstacaoSheet](../../docs/design/wireframes/EstacaoSheet.dc.html), [EstacaoEteSheet](../../docs/design/wireframes/EstacaoEteSheet.dc.html), [Estacao](../../docs/design/wireframes/Estacao.dc.html), [ParametroSheet](../../docs/design/wireframes/ParametroSheet.dc.html) e [ModuloAmbiental](../../docs/design/wireframes/ModuloAmbiental.dc.html) (copiados dos [protótipos](prototypes/), aprovados em 2026-11-30) |

## Objetivo

O usuário cadastra as estações de tratamento de cada empresa (ETE e ETA, pode haver mais de uma), com frequência ou dias de medição e os parâmetros de cada uma, incluindo um por produto químico. O lançamento vem na task 020 e as notificações na 021.

Implementação: comece pelo [plano técnico](plan.md).

## Escopo

- Estações por empresa: tipo (ETE ou ETA), nome, frequência (ETE: semanal, quinzenal ou mensal; ETA: diária) e, na ETA, os dias de medição com vigência (mudança vale a partir de hoje).
- Parâmetros por estação, com unidade e faixa opcionais; os padrões vêm prontos (ETE: pH 6 a 8 e Vazão; ETA: pH, Cloro e Turbidez).
- Migração v4 → v5 (duas tabelas novas e `station_id` no parâmetro) e backup v4 ainda restaurável.
- Telas "ETE e ETA" (estações) e da estação (parâmetros), com as sheets de cadastro, e a entrada no módulo Ambiental.
- Componente genérico `AppMultiChoiceField`.

## Fora de escopo

- Pendências por estação, tela de lançamento, linhas por estação no módulo e no Painel (task 020). Até lá o Painel não mostra pendências de ETE/ETA.
- Notificações de medição (task 021).
- Laudos e manutenções (RF-AMB-05/06, que já são prazos) e exportação (task 018).
- Reordenar estações ou parâmetros.

## Critérios de aceite

- [x] Migração v4 → v5 testada com dados (linhas antigas intactas, `station_id` nulo); backup v4 restaura e migra; backup v5 faz ida e volta com estação, dias e parâmetro.
- [x] Estações validadas (frequência por tipo, ETA com ao menos um dia, nome único por tipo), criadas com os parâmetros padrão; frequência travada com lançamentos; excluir estação ou empresa leva tudo junto.
- [x] Mudar os dias da ETA vale a partir de hoje e preserva o passado.
- [x] Parâmetros pertencem a uma estação: nome único nela, faixa opcional, frequência herdada.
- [x] "ETE e ETA": estações por tipo e desativadas; cadastrar, editar, desativar, reativar e excluir; módulo Ambiental abre a tela.
- [x] Tela da estação: cadastrar, editar, desativar, reativar e excluir parâmetros.
- [x] `AppMultiChoiceField` genérico com teste; telas e sheets novas sem estouro com fonte 2,0.
- [x] Verificado no emulador sem perder dados (banco copiado e backup antes de instalar a v5).
- [x] `dart format .`, `flutter analyze` e `flutter test` sem erros

## Links

- [Plano técnico](plan.md) · [Journal](journal.md) · [Protótipos](prototypes/)
