# Journal — 023

## 2026-12-02 — Abertura e divisão da entrega

- Aberta a partir do pedido de trabalhar nos lançamentos mensais de produtos controlados para PF e Exército. A task 023 entrega o cadastro. A task 024 depende dele para registrar a competência.
- Verificado que o app já tem módulo, licenças e os dois órgãos. O cadastro de produtos ainda não existe no código.
- Em revisão o vínculo entre produto e órgãos (C32) e a unidade do cadastro.

## 2026-12-02 — Órgão por produto confirmado

- A cliente confirmou o mesmo fluxo para Polícia Federal e Exército e informou que, no seu caso, nenhum produto precisa ser lançado para os dois órgãos. O cadastro usa um único órgão por produto.
- O exemplo usa kg. A proposta mantém unidade informada no cadastro, com kg como sugestão.

## 2026-12-02 — Cadastro encaminhado

- Campos, desativação e reativação definidos no plano. Suposições registradas em C34. Migração planejada de v5 para v6.

## 2026-12-02 — Cadastro e migração implementados

- Cadastro acessível pelos prazos em aberto do módulo; lista por situação, formulário de edição e desativação com confirmação.
- Drift v6, validação de backup atualizada e testes de preservação de dados, restauração e isolamento.

## 2026-12-02 — Fechamento do cadastro

- Critérios do cadastro conferidos. `dart format .`, `flutter analyze` e 779 testes passaram. O teste de migração preserva empresa e módulo da v5; o de backup restaura o produto cadastrado.
- A validação do fluxo completo no Android faz parte da próxima entrega (024).
