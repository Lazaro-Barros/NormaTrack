# Journal — 016 Resíduos sólidos e perigosos

## 2026-11-30 — task criada

**Feito**
- Pasta criada a partir de `_template/`, seguindo a quebra da Fase 2 em `tasks/README.md` (linha 016). Depende de 013, 014 e 015, todas concluídas.
- Ponto de partida já decidido em C7 (`docs/06-perguntas-em-aberto.md`): tipo de resíduo dentro de cada classe (I, II-A, II-B); "perigosos" = Classe I; unidade kg; cada tipo tem quantidade gerada **e** armazenada; frequência por tipo, padrão semanal.

## 2026-11-30 — refinamento com o usuário

**Decidido** (usuário, AskUserQuestion; registrado em C29 de `docs/06-perguntas-em-aberto.md`)
- Quantidade armazenada: **só digitada, sem cálculo**. O app guarda gerada e armazenada como digitadas, sem conta entre elas. O significado exato (estoque no fim do período ou entrada no período) vai como pergunta à cliente antes do relatório (task 018).
- Para um tipo contar como lançado no período, **gerada e armazenada são obrigatórias**; 0 vale. Preencher só uma dá erro no campo vazio. "Sem medição" com motivo vale para o tipo inteiro, como em Ruídos.
- Tipos semanais e mensais na mesma empresa: **uma linha por frequência** no módulo ("Resíduos semanais" e "Resíduos mensais"; com uma frequência só, apenas "Resíduos"), cada uma abrindo o lançamento do seu período. Frequências oferecidas: semanal e mensal. O Painel já mostra uma linha por frequência (task 015).

## 2026-11-30 — plano e protótipos

**Feito**
- [plan.md](plan.md) escrito; status → `planejada` (README e índice). Critérios de aceite no README.
- C29 em `docs/06-perguntas-em-aberto.md` com as decisões do refinamento e as suposições (nome único na empresa entre classes, uma casa decimal em kg, sem limites, tipo desativado para de cobrar) e a pergunta à cliente sobre "armazenada".
- Protótipos em [prototypes/](prototypes/README.md): lançamento semanal e mensal, tipos de resíduo, sheet do tipo e módulo Ambiental. Conferidos no navegador do app (sem estouro a 390 de largura).

**Decidido**
- Resíduos entram na base genérica de medições (contexto `waste`, coluna `waste_class` no parâmetro e `stored_value` na medição; migração v3 → v4), em vez de tabelas próprias — reaproveita períodos, pendências, "sem medição", Painel e exclusão em cascata. Vira D016 no fechamento.
- Linha de lançamento com dois campos num componente novo e genérico, `MeasurementPairInputRow`, em vez de estender o `MeasurementInputRow` (layouts diferentes: campos abaixo do nome, sem número nem limite).
- Só as funções puras da tela de ruídos são compartilhadas agora (`launch_rows.dart`); generalizar a tela inteira fica para a 017, que traz o terceiro caso.

**Pendente / dúvidas**
- Aprovação do plano e dos protótipos pelo usuário.

## 2026-11-30 — passo 1: resíduos na base de medições e migração v3 → v4

**Feito**
- Plano e protótipos aprovados pelo usuário ("Aprovado, implemente"); status → `em andamento`.
- `WasteClass` (novo), contexto `waste` (Resíduos, kg) e `MeasurementContext.frequencies`; `wasteClass` em `MeasurementParameter`/`Input`; `stored` em `Measurement`/`MeasurementEntry`.
- `validateParameter(input, context)` e `validateEntry(entry, context)` com as regras do plano; `ParameterField.wasteClass` e `EntryField.stored`.
- Colunas `measurement_parameters.waste_class` e `measurements.stored_value`; v4 com `from3To4` (`addColumn`), `drift_schema_v4.json`, `schema_v4.dart`. `make-migrations` de novo: sem diff.
- Repositório local e fake gravam/leem os campos novos; o fake passou a recusar troca de frequência com medição (como o real), para os testes de tela.
- Testes: enums (`WasteClass`, contexto e frequências), validação de tipo e entrada de resíduo, pendências semanais e mensais separadas, repositório (classe, nome único entre classes, gerada/armazenada, incompleta não grava, armazenada em ruído recusada, exclusão da empresa), migração v3 → v4 com dados, backup v3 → v4 e ida e volta v4 com resíduo. 565 testes verdes.

**Decidido**
- Dois testes antigos do repositório trocavam um parâmetro de **ruído** para mensal; como ruído agora só aceita semanal, passaram a usar um parâmetro da ETE (o comportamento testado — trava de frequência e período de outra frequência — é o mesmo).
- `pending_section.dart`: até o passo 4, pendência de resíduos abre o módulo Ambiental (TODO marcado), com ícone `Icons.recycling`.

## 2026-11-30 — passo 2: MeasurementPairInputRow

**Feito**
- `lib/app/widgets/measurement_pair_input_row.dart`: nome e anterior com ⋮ em cima; dois campos com rótulo acima, unidade no sufixo e erro com `FieldErrorText` abaixo de cada um; modo sem medição com "Desfazer"; campos empilhados acima de 1,3× de fonte (mesma constante do `MeasurementInputRow`).
- Teste com 8 casos (rótulos e semântica, lado a lado, erro, menu, sem medição, 2× e não linear sem estouro com nome longo e dois erros, empilhamento em 2×). Componente documentado em `docs/07-design-system.md`.

**Decidido**
- Os rótulos visíveis ("Gerada") ficam fora da semântica; o leitor de tela lê o rótulo completo do campo ("Gerada de Óleo usado"), para não repetir o texto.

## 2026-11-30 — passo 3: tipos de resíduo

**Feito**
- Rota `AppRoutes.wasteTypes` (`…/ambiental/residuos/tipos`), por enquanto como filha direta do módulo; vira filha de `residuos` no passo 4.
- `waste_types_screen.dart`: seções por classe ("Classe I · perigosos" etc., com a contagem), "Desativados" com classe e frequência, FAB "Novo tipo", vazio com "Cadastrar tipo". `openWasteTypeSheet` grava, desativa, reativa e exclui (confirmação), e trava a frequência quando o tipo já tem lançamento.
- `waste_type_sheet.dart`: Nome*, Classe* (I / II-A / II-B, sem escolha inicial, ajuda com exemplos da classe) e Frequência (Semanal | Mensal).
- `wasteTypesProvider`, `wasteMeasurementsProvider` e rótulos novos em `measurement_labels.dart` (`wasteClassTitle`, `previousPairLabel`, `typesSubtitle`, `wasteRowTitle`, `periodSavedLabel`, `periodNoun`).
- 9 testes de tela (cadastro, erros, ordem das seções, troca de classe, frequência travada, desativar/reativar/excluir, fonte 2×, módulo desligado).

**Decidido** (desvio do plano, design system)
- Componente novo **`AppSegmentedField`** em `lib/app/widgets/` (com teste): o plano previa `SegmentedButton` solto na sheet, mas o rótulo com `*` e o erro com ícone só existem em `FieldParts`, que não pode ser usado fora de `lib/app/widgets/`. Documentado em `docs/07-design-system.md`.
- **`SectionCard`**: título longo com legenda ("Classe II-A · não perigosos, não inertes" + "2") estourava a linha. O cabeçalho virou um `Wrap` com `spaceBetween`: na mesma linha quando cabe (legenda à direita, alinhada embaixo), senão a legenda desce. Teste novo no componente; o resto da suíte segue verde.
- Snackbars em sequência ficam na fila (comportamento do Material); o teste de excluir confere os dados em vez da mensagem.

## 2026-11-30 — passo 4: lançamento, módulo e Painel

**Feito**
- `launch_rows.dart` com `savedIn`, `rowsFor` e `previousMeasurement` (funções puras); a tela de ruídos passou a usá-las (os 16 testes dela seguem verdes). O snackbar de ruídos usa `periodSavedLabel` (mesmo texto "Semana 40 salva").
- `waste_launch_screen.dart`: frequência pela query (`frequencia=semanal|mensal`), período pela query `periodo`; um `SectionCard` por classe com "n de m"; `MeasurementPairInputRow` (Gerada/Armazenada, kg, anterior "120,0 · 80,0 kg"); checagem na tela antes de gravar ("Informe a quantidade" no campo vazio, "Valor inválido"); "sem medição" por tipo e no período (só nos tipos vazios); descartar alterações; vazios "Nenhum tipo neste período" e "Nenhum tipo de resíduo semanal/mensal" com "Cadastrar tipo" já na frequência da tela.
- Rotas: `AppRoutes.waste(companyId, frequency:, period:)`, `AppRoutes.frequencyFromSlug`; `tipos` virou filha de `residuos` (voltar dos tipos cai no lançamento).
- `MonitoringSection`: linha "Resíduos" (sem tipos: "Nenhum tipo cadastrado"), ou "Resíduos semanais"/"Resíduos mensais" com "n tipos"; situação por frequência ("2 meses atrasados"). `monitoringStatus` recebe a frequência e o rótulo do vazio.
- Painel: `launchRouteFor` abre `AppRoutes.waste` com a frequência e o período mais antigo; ícone `Icons.recycling`.
- Testes: 12 da tela de lançamento, 3 de resíduos no módulo, 1 no Painel (mensal atrasado → "Lançar" abre agosto), rótulos novos. 605 testes verdes.

**Decidido**
- O título do vazio diz a frequência ("Nenhum tipo de resíduo mensal"), porque a empresa pode ter tipos semanais e nenhum mensal; o plano previa só "Nenhum tipo de resíduo".
- No Painel o título continua "Resíduos · empresa"; o período ("Semana 40 · …" ou "Agosto/2026 · …") já diferencia as frequências.

## 2026-11-30 — passo 5: verificação no emulador

**Feito**
- Antes de instalar: banco copiado para o scratchpad (`antes-016.sqlite`, v3, `quick_check` ok, 5 empresas, 2 parâmetros, 4 medições) e backup feito pelo app (Ajustes → Fazer backup; a folha de compartilhamento foi fechada sem enviar, e o arquivo `NormaTrack-backup-2026-11-30-1445.ntbackup` foi copiado para o scratchpad). Instalação com `flutter build apk --debug` + `adb install -r`.
- Migração: banco na v4, `quick_check` ok; `companies`, `company_modules`, `company_authorities`, `deadlines`, `deadline_reminders`, `measurement_parameters` e `measurements` iguais ao banco anterior, linha a linha; colunas novas nulas.
- Telas (Indústria Alfa Ltda, dados de teste): módulo com "Resíduos · Nenhum tipo cadastrado" → vazio "Nenhum tipo de resíduo semanal" → cadastro de "Oleo usado" (Classe I) com o erro "Escolha a classe" antes; "Papelao" (II-A) e "Entulho" (II-B, mensal) pela tela de tipos; lançamento da semana 49 com os dois cards, erro "Informe a quantidade" só no campo vazio, depois 310/0 salvo ("Semana 49 salva"); módulo com "Resíduos semanais · Em dia" e "Resíduos mensais · A lançar"; mês com "Sem medição neste mês" (motivo "Sem obra"), "Descartar alterações?" com "neste mês", "Novembro/2026 salvo". Banco no fim: tipos e lançamentos gravados como digitados; parâmetros e medições antigos com o mesmo `updated_at`.
- Fonte 2,0: Empresa, módulo, lançamento (campos empilhados, título longo de classe quebra a linha), tipos e sheet sem estouro. Fonte de volta a 1,0.

**Decidido**
- Correção: no `AppSegmentedField` desabilitado (frequência travada) o tema apagava os dois segmentos iguais e não dava para ver a frequência. Agora o escolhido fica na cor suave (`primaryContainer` com texto `primary`). Teste no componente e nota no design system.
- Com fonte grande, a legenda do `SectionCard` que desce de linha fica à esquerda (o `Wrap` não alinha uma linha sozinha à direita). Fica assim: legível e sem estouro.

**Pendente / dúvidas**
- A primeira abertura de um APK debug no emulador fica alguns segundos com a tela preta (JIT); não é erro do app.
- Os tipos e lançamentos de teste ficam na Indústria Alfa Ltda.

## 2026-11-30 — fechamento

**Feito**
- Os 9 critérios de aceite atendidos (README). Status → `concluída` no README e no índice.
- Docs: `docs/03-dominio.md` (glossário de R.S./R.P., diagrama sem `WasteRecord`, regras de resíduos), `docs/decisoes.md` (**D016** — resíduos na base de medições; D005 aponta para ela), `docs/02-requisitos.md` (RF-AMB-03/04 refinados), `docs/04-arquitetura.md`, `docs/05-roadmap.md` (item marcado), `docs/06-perguntas-em-aberto.md` (C29), `docs/07-design-system.md` (componentes `MeasurementPairInputRow` e `AppSegmentedField`, `SectionCard`, telas de lançamento e tipos, módulo e Painel).
- Wireframes aprovados copiados para `docs/design/wireframes/` com nomes próprios (`LancamentoResiduos`, `LancamentoResiduosMensal`, `TiposResiduo`, `TipoResiduoSheet`) e `ModuloAmbiental` substituído pela versão com as linhas de resíduos (links entre telas ajustados).

**Como verificar**
- `dart format .`, `flutter analyze` e `flutter test` (605 testes); `dart run drift_dev make-migrations` sem diff.
- No app: Empresa → Ambiental → "Resíduos" → cadastrar tipos (um mensal) → lançar a semana e o mês; Painel lista atrasos de resíduos com "Lançar".

**Pendente / dúvidas**
- C29 com a cliente, principalmente o que é "armazenada" (estoque no fim do período ou entrada no período), antes da exportação (task 018).
- Generalizar a tela de lançamento fica para a 017 (terceiro caso, ETE/ETA).

**Refs:** commits a950d00, 9a7f618, 2aacc9b, 83b1595, 5e082b6 · [D016](../../docs/decisoes.md#d016--resíduos-na-base-de-medições)
