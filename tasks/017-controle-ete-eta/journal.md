# Journal — 017 Controle da ETE/ETA

Entradas em ordem cronológica, mais recentes no fim. Não apagar entradas antigas.

## 2026-11-30 — task criada

**Feito**
- Pasta criada a partir de `_template/`, seguindo a quebra da Fase 2 em `tasks/README.md` (linha 017). Depende de 013, 014 e 015, concluídas; a 016 é o modelo mais recente.
- Lidos: `docs/02-requisitos.md`, `03-dominio.md`, `05-roadmap.md`, `06-perguntas-em-aberto.md` (C8, C26, C29), `07-design-system.md`, `briefing-videos.md`, D012–D016, planos e journals das tasks 013–016 e o código de medições, migração e backup.
- Ponto de partida (C8, cliente): ETE mede pH, vazão e tipo e quantidade de cada produto químico, semanal, quinzenal ou mensal, pH de 6 a 8; ETA mede pH, cloro, turbidez e produto usado, todo dia; pode haver mais de uma ETE ou ETA. Quinzena = dias 1 a 15 e 16 ao fim do mês (suposição).

## 2026-11-30 — refinamento com o usuário

**Decidido** (usuário, AskUserQuestion; registrado em C30 de `docs/06-perguntas-em-aberto.md`)
- Estações com **cadastro próprio** (tela de estações; os parâmetros ficam dentro de cada uma).
- Produto químico: **um parâmetro por produto** ("Cal" em kg); no lançamento só a quantidade. Descartado: lista livre a cada lançamento.
- Frequência **por estação**: ETE semanal, quinzenal ou mensal, escolhida no cadastro; ETA sempre diária. Trava depois do primeiro lançamento.
- Parâmetros padrão **vêm prontos** ao criar a estação (ETE: pH 6–8 e Vazão; ETA: pH, Cloro e Turbidez), editáveis.
- ETA: o usuário escolhe os **dias da semana** de medição em cada estação, e pode **ligar ou desligar a notificação de medição** (pedido novo, além das opções oferecidas).
- Mudar os dias de uma ETA vale **só daqui para frente**; o app guarda desde quando vale cada escolha.
- Módulo e Painel: **uma linha por estação**; "Lançar" abre direto a estação (task 020).
- Notificações de medição (task 021): interruptor em **toda estação** (ETE e ETA; ruídos e resíduos não), horário **fixo às 8h**, como os prazos; ETA avisa em cada dia marcado, ETE no último dia da semana, quinzena ou mês; o aviso some se a medição já tiver sido lançada.
- **Divisão em três tasks**: 017 estações e parâmetros; 020 lançamento, módulo e Painel; 021 notificações. Ordem 017 → 020 → 021 → 018; a 018 e a 019 mantêm os números.

**Feito**
- `docs/02-requisitos.md`: RF-AMB-07 refinado e requisito novo RF-AMB-08 (notificação de medição).
- C30 em `docs/06-perguntas-em-aberto.md`; quebra da Fase 2 em `tasks/README.md` atualizada.

## 2026-11-30 — plano e protótipos

**Feito**
- [plan.md](plan.md) escrito; status → `planejada`. Protótipos em [prototypes/](prototypes/README.md).
- Conferido no emulador (só leitura): banco v4 sem nenhum parâmetro de ETE/ETA.

**Decidido** (agente)
- Estações em tabela própria e dias da ETA em tabela filha de vigências; parâmetro ganha `station_id` (migração v4 → v5).
- A generalização da tela de lançamento (adiada na 016) é avaliada no plano da 020, que cria a tela; recomendação registrada no [plano](plan.md#divisão-do-rf-amb-07-decidida-com-o-usuário).
- Até a 020, o Painel esconde pendências de ETE/ETA (não há tela de lançamento nem a regra dos dias).

**Pendente / dúvidas**
- Aprovação do plano e dos protótipos pelo usuário.
- Suposições em C30: unidades padrão, sete dias marcados na ETA nova, ETE nova semanal, nome único por tipo, duas casas decimais.

## 2026-11-30 — passo 1: domínio de estações

**Feito**
- Plano e protótipos aprovados pelo usuário ("Aprovado, implemente"); status → `em andamento`.
- Novos: `Weekdays`, `TreatmentStation`/`Input`/`StationSchedule` (`weekdaysOn`, `chargesOn`), `validateStation`, `stationDefaults` e a interface `TreatmentStationRepository`; exceções `StationValidationException` e `StationNotFoundException`.
- `MeasurementContext` ganha `usesStation`, `stationLabel` e as frequências restritas (ETE semanal, quinzenal ou mensal; ETA diária). 620 testes verdes.

**Decidido** (desvio do plano)
- A mudança do `MeasurementContext` veio para o passo 1 (a validação da estação depende das frequências).

## 2026-11-30 — passo 2: tabelas, migração v5, repositórios e backup

**Feito**
- `treatment_stations` e `treatment_station_schedules` (`station_tables.dart`), `measurement_parameters.station_id`; schema v5 com `from4To5`, `drift_schema_v5.json`, `schema_v5.dart`. `make-migrations` de novo: sem diff.
- `LocalTreatmentStationRepository` (padrões na mesma transação, frequência travada com medição, vigência dos dias, cascata). `LocalMeasurementRepository.createParameter` com `stationId`: nome, posição e frequência por estação.
- Excluir empresa leva estações e dias; backup exige as tabelas novas na v5.
- Painel filtra os contextos com estação até a 020.
- `FakeTreatmentStationRepository` e ajustes no fake de medições e no `pumpApp`.
- Testes: repositório de estações, parâmetro de estação, migração v4 → v5 com dados, índices, backup (v4 migrado, ida e volta com estação, v5 sem as tabelas recusado), cascata da empresa, Painel. 649 verdes. Com o `from4To5` vazio, os testes de migração e de backup antigo falham (arquivo restaurado da cópia).

**Decidido**
- Os testes do repositório que trocavam a frequência de um parâmetro da ETE passaram a usar um tipo de resíduo: parâmetro de estação não muda de frequência sozinho.

## 2026-11-30 — passo 3: AppMultiChoiceField

**Feito**
- `lib/app/widgets/app_multi_choice_field.dart` (várias opções com `FilterChip`), com 8 testes (marcar e desmarcar, cores, toque de 48, leitor de tela, erro, desabilitado, fonte 2× e não linear). Documentado em `docs/07-design-system.md`. 657 testes verdes.

## 2026-11-30 — passo 4: telas de cadastro

**Feito**
- Rotas `AppRoutes.stations` e `AppRoutes.station`; `stations_screen.dart` (com `openStationSheet`), `station_sheet.dart`, `station_screen.dart` (com `openStationParameterSheet`), `station_parameter_sheet.dart`, `station_providers.dart` e `station_labels.dart`.
- Módulo Ambiental: linha "ETE e ETA" com a contagem de estações ativas.
- Testes de tela (lista, cadastro de ETE e ETA, erros, dias, frequência travada, parâmetros e produtos, desativar, reativar, excluir, inexistente, fonte 2×), de rótulos e da linha no módulo. 683 verdes.

**Decidido** (detalhes não previstos no plano)
- Estação desativada mostra "· desativada" na descrição da tela dela.
- Limites do parâmetro aceitam até 6 dígitos inteiros (vazões passam de 9999).

## 2026-12-01 — passo 5: verificação no emulador

**Feito** (emulador `Medium_Phone_API_37.0`, dados de teste preservados)
- Antes de instalar (2026-11-30): banco copiado para o scratchpad (`antes-017.sqlite`, v4, `quick_check` ok: 5 empresas, 8 prazos, 38 lembretes, 5 parâmetros, 7 medições) e backup feito pelo app (`NormaTrack-backup-2026-11-30-1556.ntbackup`; folha fechada sem enviar; cópia em `/sdcard/Download/antes-task017.ntbackup`). O trabalho foi interrompido antes da instalação; em 2026-12-01 o banco foi conferido (arquivo idêntico) antes de seguir.
- `flutter build apk --debug` + `adb install -r`. Banco na v5, `quick_check` e `foreign_key_check` ok, as sete tabelas antigas iguais linha a linha, `station_id` nulo, tabelas novas vazias.
- Restaurado pelo app o backup v4 (confirmação "5 empresas e 6 prazos"): v5, tabelas iguais.
- Fluxo na Indústria Alfa Ltda: módulo com "ETE e ETA · Nenhuma estação cadastrada" → erros "Escolha o tipo" e "Informe o nome" → "ETE principal" quinzenal (nasce com pH 6–8 e Vazão) → produto "Cal" em kg → pH editado para 6,0 a 8,5 → "SAAE de Jucas" segunda a sexta (pH, Cloro, Turbidez) → dias mudados no mesmo dia para seg a qui (uma vigência só). Lista, módulo ("2 estações") e Painel (sem linhas de ETE/ETA) conferidos.
- Fonte 2,0: módulo, lista, tela da estação e as três sheets, com rolagem até "Salvar" com o teclado aberto; sem estouro no log. Fonte de volta a 1,0.
- No fim, as tabelas antigas seguem iguais; os 5 parâmetros antigos sem mudança, mais 6 das duas estações de teste.

**Decidido**
- Correção: com fonte 2,0, "Quinzenal" quebrava no meio da palavra no seletor de frequência (o teste não pegava: não há estouro). `AppSegmentedField` agora empilha as opções quando um rótulo não cabe, com cantos `md`. Dois testes novos no componente; 685 testes verdes. Vale para todo o app.

**Pendente / dúvidas**
- No emulador a mudança de dias foi no mesmo dia da criação; a preservação do passado (vigências em dias diferentes) está coberta só por testes.
- As estações "ETE principal" e "SAAE de Jucas" ficam como dados de teste da Indústria Alfa Ltda.

## 2026-12-01 — fechamento

**Feito**
- Os 9 critérios de aceite atendidos (README). Status → `concluída` no README e no índice.
- Docs: `docs/03-dominio.md` (glossário, diagrama com vigências, regras de estações e dias), `docs/decisoes.md` (**D017**), `docs/04-arquitetura.md`, `docs/05-roadmap.md` (ETE/ETA em parte; item novo de notificações), `docs/06-perguntas-em-aberto.md` (C30), `docs/07-design-system.md` (`AppMultiChoiceField`, `AppSegmentedField`, telas "ETE e ETA" e "Estação", módulo). `docs/02-requisitos.md` já tinha RF-AMB-07 refinado e RF-AMB-08.
- Wireframes aprovados copiados para `docs/design/wireframes/` (`Estacoes`, `EstacaoSheet`, `EstacaoEteSheet`, `Estacao`, `ParametroSheet`; `ModuloAmbiental` substituído), links conferidos.

**Como verificar**
- `dart format .`, `flutter analyze` e `flutter test` (685 testes); `dart run drift_dev make-migrations` sem diff.
- No app: Empresa → Ambiental → "ETE e ETA" → criar uma ETE e uma ETA, adicionar um produto, mudar os dias.

**Pendente / dúvidas**
- C30 com a cliente (unidades padrão e demais suposições).

**Para a task 020** (lançamento e pendências; decisões do usuário nas entradas de 2026-11-30 e em C30)
- Pendências de ETE/ETA: agrupar **por estação** (hoje `groupPendingLaunches` agrupa por empresa, contexto e frequência); cobrar só se `TreatmentStation.chargesOn(período)`; não cobrar estação desativada ou excluída (os parâmetros dela não são arquivados junto, então o repositório precisa juntar a estação).
- Tirar o filtro de contextos com estação em `dashboard_screen.dart`, apontar `launchRouteFor` para a estação (`pending_section.dart`, `TODO(RF-AMB-07)`) e trocar a linha "ETE e ETA" do módulo por uma por estação (`monitoring_section.dart`), mantendo um caminho para o cadastro.
- `validateEntry` para os contextos com estação: valor não negativo; avisos de limite com até duas casas (`formatMeasure`; o `MeasurementInputRow` usa uma casa por padrão e `limitLabel` formata com uma).
- Avaliar no plano a generalização da tela de lançamento (recomendação no [plano](plan.md#divisão-do-rf-amb-07-decidida-com-o-usuário)).

**Para a task 021** (notificações, RF-AMB-08)
- Interruptor em cada estação (coluna nova, migração), às 8h: ETA em cada dia de medição, ETE no último dia do período; cancelar se já lançado. Suposições em C30: o interruptor geral de Ajustes também vale e a estação nova nasce ligada.

**Refs:** commits c08108b, cf18db3, c23d01b, 38f8792, 2f8e295 · [D017](../../docs/decisoes.md#d017--estações-de-tratamento-e-dias-de-medição)
