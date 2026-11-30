# 016 — Resíduos sólidos e perigosos

| | |
|---|---|
| **Status** | concluída |
| **Fase** | 2 ([roadmap](../../docs/05-roadmap.md)) |
| **Requisitos** | RF-AMB-03, RF-AMB-04 |
| **Depende de** | 013 (base de medições), 014 (tela de lançamento de ruídos), 015 (Painel com pendências) |
| **Wireframe** | [LancamentoResiduos](../../docs/design/wireframes/LancamentoResiduos.dc.html), [LancamentoResiduosMensal](../../docs/design/wireframes/LancamentoResiduosMensal.dc.html), [TiposResiduo](../../docs/design/wireframes/TiposResiduo.dc.html), [TipoResiduoSheet](../../docs/design/wireframes/TipoResiduoSheet.dc.html) e [ModuloAmbiental](../../docs/design/wireframes/ModuloAmbiental.dc.html) (copiados dos [protótipos](prototypes/)) |

## Objetivo

O usuário cadastra os tipos de resíduo de cada empresa, separados por classe (Classe I = perigosos, II-A, II-B), e lança a cada período a quantidade **gerada** e a **armazenada** de cada tipo, em kg. As pendências aparecem no módulo Ambiental e no Painel, como em Ruídos.

Implementação: comece pelo [plano técnico](plan.md).

## Escopo

- Base de medições: contexto `waste` (Resíduos, kg, semanal ou mensal), classe do tipo (`WasteClass`: I, II-A, II-B) e quantidade armazenada na medição; migração v3 → v4 (duas colunas novas) e backup v3 ainda restaurável.
- Componente genérico `MeasurementPairInputRow` (dois valores por linha) em `lib/app/widgets/`.
- Tela "Tipos de resíduo" com cadastro e edição numa sheet (nome, classe, frequência), desativar, reativar e excluir.
- Tela de lançamento de resíduos por frequência: um card por classe, gerada e armazenada por tipo, "sem medição" por tipo e no período, salvar parcial.
- Módulo Ambiental: linhas de resíduos na seção "Automonitoramento" (uma por frequência quando houver as duas).
- Painel: pendências de resíduos com "Lançar" abrindo o período certo.

## Fora de escopo

- Exportação (task 018) e cálculo de estoque a partir de gerada/armazenada (decidido: só digitado).
- ETE/ETA e a generalização da tela de lançamento (task 017).
- Reordenar tipos; limites para resíduos; outras unidades além de kg.

## Critérios de aceite

- [x] Migração v3 → v4 testada com dados (linhas antigas intactas, colunas novas nulas); backup v3 restaura e migra; backup v4 faz ida e volta com resíduos.
- [x] Domínio valida tipo de resíduo (classe obrigatória, só semanal ou mensal, sem limites, nome único na empresa) e lançamento (gerada e armazenada juntas, 0 vale, sem negativos, "sem medição" com motivo); pendências separadas por frequência.
- [x] "Tipos de resíduo": cadastrar, editar (classe e, sem lançamentos, frequência), desativar, reativar e excluir com confirmação; tipos agrupados por classe.
- [x] Lançamento: um card por classe com "n de m", dois campos por tipo com o anterior, erro quando só um dos dois é preenchido, "sem medição" por tipo e no período, navegação de períodos semanal ou mensal sem passar do atual, "Descartar alterações?".
- [x] Módulo Ambiental mostra "Resíduos" (ou "Resíduos semanais" e "Resíduos mensais") com a situação e abre o período pendente mais antigo.
- [x] Painel lista as pendências de resíduos e "Lançar" abre a frequência e o período certos.
- [x] `MeasurementPairInputRow` genérico, com teste e fonte 2,0 sem estouro; telas novas sem estouro com fonte 2,0.
- [x] Verificado no emulador sem perder dados (banco copiado e backup antes de instalar a v4).
- [x] `dart format .`, `flutter analyze` e `flutter test` sem erros

## Links

- [Plano técnico](plan.md) · [Journal](journal.md) · [Protótipos](prototypes/)
