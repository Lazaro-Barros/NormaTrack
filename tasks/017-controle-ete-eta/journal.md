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
