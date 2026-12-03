# 024 — Lançamentos mensais de produtos controlados

| | |
|---|---|
| **Status** | concluída |
| **Fase** | 3 ([roadmap](../../docs/05-roadmap.md)) |
| **Requisitos** | RF-PCT-03 |
| **Depende de** | [023 — Cadastro de produtos controlados](../023-cadastro-produtos-controlados/) |
| **Referência de interface** | [Lançamento mensal de resíduos](../../docs/design/wireframes/LancamentoResiduosMensal.dc.html) |

## Objetivo

Registrar entradas e consumos por produto, calcular o saldo disponível após cada movimento e consultar o fechamento mensal. O fluxo é o mesmo para Polícia Federal e Exército.

## Fora de escopo

- Gestão de compras, importação de notas e edição direta de saldo. A entrada é uma movimentação do estoque do produto.
- Relatório mensal exportável por órgão (RF-PCT-04).
- Envio a sistemas externos, anexos de notas e mudanças nas licenças existentes.

## Critérios de aceite

- [x] Pelo módulo Produtos controlados, é possível abrir a competência mensal e consultar o histórico.
- [x] Cada produto começa com saldo zero e aceita várias entradas e vários consumos datados. Empresa e órgão vêm do cadastro do produto.
- [x] O saldo é recalculado a cada movimentação. O app impede consumo acima do saldo disponível e aceita consumir exatamente o saldo.
- [x] O resumo mensal calcula saldo inicial, total de entradas, total consumido e saldo final. O saldo passa para o mês seguinte.
- [x] É possível consultar as movimentações de produtos desativados.
- [x] Os lançamentos persistem após reabrir o app e estão incluídos no backup.
- [x] Fluxo de estoque conferido no Android com dados fictícios para PF e Exército.
- [x] `dart format .`, `flutter analyze` e `flutter test` passam.

[Plano técnico](plan.md) · [Journal](journal.md) · [Protótipo de fluxo](prototypes/README.md)
