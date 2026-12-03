# Journal — 024

## 2026-12-02 — Abertura e refinamento

- Aberta para entregar o RF-PCT-03, depois do cadastro na task 023. O relatório por órgão permanece uma entrega separada do roadmap.
- O briefing confirma o período mensal e os campos de uso, nota fiscal e estoque final. Em revisão a forma de registrar estoque, notas e produtos vinculados aos dois órgãos (C10, C32 e C33).
- Esboçado um fluxo com o navegador de meses existente para revisar a experiência antes da implementação.

## 2026-12-02 — Uso mensal confirmado como entrega mínima

- A cliente descreveu compras durante o mês, identificadas por data, quantidade e nota fiscal. Densidade e pureza aparecem como detalhes do exemplo de compra.
- O registro de fechamento informa quanto foi utilizado no mês. A cliente aceitou começar por esse registro, com o mesmo fluxo para PF e Exército.
- A resposta não definiu o cálculo do estoque nem a quantidade de notas por produto no mês. Levada para revisão a proposta de compras opcionais registradas separadamente e de estoque final manual opcional.

## 2026-12-02 — Cálculo do saldo e limite do escopo

- O usuário confirmou que o app calcula o estoque final. Cadastro manual de estoque e de compras fica fora desta entrega.
- Mantido o lançamento de uso por produto e mês. O saldo é derivado do saldo de abertura mais entradas menos uso. O exemplo de 10 kg de compra descreve uma entrada necessária ao cálculo, ainda sem fonte de dados definida no app.
- Em aberto a fonte das entradas de cada mês e do saldo de abertura para produtos que já têm estoque. Esses dados precisam estar disponíveis para o cálculo.

## 2026-12-02 — Entradas e consumos por produto confirmados

- O usuário definiu a origem do saldo: a pessoa cadastra o produto e registra a entrada. Depois registra consumos e pode repetir as duas operações quantas vezes precisar, enquanto tiver saldo para consumir.
- O resumo mensal passa a ser calculado pelas movimentações, em vez do preenchimento de um total mensal de uso. O saldo não será digitado. A tela de entrada registra movimentação de estoque.
- O roteiro de teste cobre entradas e consumos alternados, consumo acima do saldo e transporte do saldo de fechamento para o mês seguinte. Em revisão os dados fiscais opcionais e as regras de correção.

## 2026-12-02 — Política do diário definida antes da implementação

- Datas retroativas com validação de todos os saldos, ordem de inclusão no mesmo dia e diário sem alteração de registros gravados. Milésimos exatos e NF opcional em texto. Suposições registradas em C33/C34. Migração planejada de v6 para v7.

## 2026-12-02 — Diário e detalhe integrados

- Cadastro da task 023 verificado e publicado em `95286de`. Implementados o diário transacional, o detalhe com saldo disponível e competência, os formulários datados e a migração v7.
- Cada formulário de movimento valida a unidade e o órgão exibidos ao abrir; isso evita reinterpretar um lançamento caso o cadastro seja alterado antes de salvar.

## 2026-12-02 — Verificação automatizada

- `dart format .` e `flutter analyze` concluídos. Os 793 testes passaram, incluindo dezembro/janeiro, disputa pelo mesmo saldo, NF com zeros à esquerda, cobertura retroativa, desativação, reabertura e restauração do diário.
- A migração v6 → v7 preservou os produtos já cadastrados e desativados. Os testes estruturais exercitaram as migrações de todas as versões anteriores.
- O compilador de shaders do SDK local bloqueou o build Android padrão. Para o teste Android, foi recompilado o kernel Dart atual e reutilizado o APK de depuração local da mesma versão do Flutter, preservando seus shaders já compilados.

## 2026-12-03 — Validação Android e fechamento

- No emulador Android API 37, o APK de depuração com o código Dart atual foi instalado em uma partição de dados temporária. Uma empresa e dois produtos fictícios foram cadastrados pelo módulo.
- Polícia Federal: consumo sem entrada recusado. Dezembro/2025 abriu em 0 kg. Entradas de 10 e 4 kg, com NF `000` preservada na primeira, e consumos de 3 e 2 kg produziram totais de 14 e 5 kg e fechamento de 9 kg. Janeiro/2026 abriu com 9 kg. Consumir 10 kg foi recusado e manteve o saldo. Consumir 9 kg foi aceito e deixou 0 kg, com fechamento de dezembro ainda em 9 kg.
- A edição mostrou unidade e órgão vinculados ao histórico. Após desativar, o produto da PF continuou na lista de desativados, com fechamento e NF consultáveis e ações de lançamento ocultas.
- Exército: o produto abriu com zero, recebeu 2,345 kg e consumiu 1,234 kg. A listagem e o saldo de 1,111 kg persistiram após encerrar e reabrir o app.
- A formatação, a análise e os 793 testes passaram também sobre a main com o commit de versão `5aed033`. Todos os critérios das tasks 023 e 024 foram atendidos. A validação do backup e das migrações ocorreu pela suíte automatizada.
- Permanecem as confirmações de produto e do diário registradas em C33/C34 e o relatório por órgão em RF-PCT-04.
