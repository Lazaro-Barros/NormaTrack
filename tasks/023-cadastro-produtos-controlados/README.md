# 023 — Cadastro de produtos controlados

| | |
|---|---|
| **Status** | concluída |
| **Fase** | 3 ([roadmap](../../docs/05-roadmap.md)) |
| **Requisitos** | RF-PCT-02 |
| **Depende de** | 002, 003 e 007 (concluídas) |
| **Próxima entrega** | [024 — Lançamentos mensais](../024-lancamentos-produtos-controlados/) |

## Objetivo

Cadastrar os produtos da empresa que serão usados nos lançamentos mensais de Polícia Federal e Exército.

## Escopo

- Cadastro no módulo Produtos controlados da empresa, compartilhando os padrões de lista e edição do app.
- Persistência local do produto por empresa com um único órgão, Polícia Federal ou Exército (C32).
- Produto criado com saldo zero. As movimentações que compõem o saldo e a consulta de histórico entram na task 024.

## Fora de escopo

- Lançamentos mensais, previstos na task 024.
- Relatório por órgão (RF-PCT-04), integração com sistemas externos e mudanças nas licenças existentes.

## Critérios de aceite

- [x] Uma empresa com o módulo habilitado permite acessar o cadastro de seus produtos.
- [x] O cadastro lista, cria, edita e desativa produtos da empresa.
- [x] Cada produto tem exatamente um órgão, PF ou Exército.
- [x] A migração preserva os dados antigos e o backup inclui os novos dados.
- [x] `dart format .`, `flutter analyze` e `flutter test` passam.

[Plano técnico](plan.md) · [Journal](journal.md)
