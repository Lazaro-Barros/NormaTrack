# Journal — 018

## 2026-12-02 — Abertura e plano inicial

- Aberta a task reservada no índice da Fase 2. As tasks 014, 016 e 020 já entregaram os lançamentos que a planilha exporta.
- Registrado plano reutilizando repositórios de medições e estações e a folha de compartilhamento do Android. A task 021 pode evoluir em paralelo e a 022 é transversal.
- A dúvida C29 segue aberta. O escopo inicial exporta os valores por lançamento. As propostas de intervalo e seleção de conteúdo constam no plano para revisão.
- Pendente validar o pacote XLSX no spike e conferir a leitura em aplicativo independente.

## 2026-12-02 — Regra de quantidade armazenada

- O usuário trouxe a resposta da cliente: o relatório deve mostrar o total do que ficou no depósito mais o que entrou.
- O lançamento guarda uma quantidade “Armazenada” por tipo e período. O plano prevê exportar esse total informado e registra a necessidade de confirmar o preenchimento histórico antes de automatizar cálculos.

## 2026-12-02 — Filtro aprovado e spike verificado

- O usuário aprovou incluir apenas os períodos inteiramente contidos no filtro inclusivo, iniciar no mês atual com os quatro conteúdos selecionados e usar uma opção Resíduos com classe na planilha.
- O dry-run resolveu `excel 4.0.6` com `archive 3.6.1` e versões compatíveis de `equatable` e `xml`. O openpyxl 3.1.5 abriu o XLSX do protótipo, leu as abas e datas, distinguiu o zero do vazio, preservou texto com acentos e `=` inicial e conseguiu editar e salvar o arquivo.
- Flutter encontrou o emulador Android 17 (API 37).

## 2026-12-02 — Consulta, planilha e tela implementadas

- A consulta cruza os parâmetros e as estações pelos IDs, guarda o período completo e respeita a exclusão lógica dos repositórios. A planilha registra datas, quantidades e justificativas como tipos de célula próprios.
- A tela reaproveita o seletor de conteúdo, as linhas de navegação e a barra de ações do design system. O adaptador gera bytes em isolate e usa `share_plus` para a folha de compartilhamento.
- `dart format .` e `flutter analyze` passaram. `flutter test` passou com 769 testes, incluindo a consulta com SQLite em memória, a planilha e os estados da tela.
