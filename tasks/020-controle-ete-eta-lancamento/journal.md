# Journal — 020 Controle da ETE/ETA: lançamento e pendências

Entradas em ordem cronológica, mais recentes no fim. Não apagar entradas antigas.

## 2026-12-02 — task criada e refinada

**Feito**
- Pasta criada a partir de `_template/`, reservada em `tasks/README.md` ("Fase 2 — quebra em tasks", linha 020). Veio da 017 (concluída em 2026-12-01), seção "Para a task 020" do journal dela.
- Lidos: README, plano e journal da 017; `docs/02-requisitos.md` (RF-AMB-07/08), `03-dominio.md`, `decisoes.md` (D015 a D017), `06-perguntas-em-aberto.md` (C8, C26, C30), `07-design-system.md`; planos e journals das tasks 014, 015 e 016; o código de pendências, repositório de medições, telas de ruídos, módulo e Painel.
- Escopo com 9 critérios de aceite (o último é format/analyze/test): cabe numa task, sem quebra.

**Decidido** (usuário, AskUserQuestion; registrado em C31)
- ETA com navegação **dia a dia**: o dia sem medição prevista avisa "Sem medição prevista neste dia" e aceita lançamento opcional, que não cobra. Descartado: pular direto entre os dias de medição.
- **Atraso sem limite** de dias na ETA (como C26). Descartado: limitar aos últimos 30 dias.

**Decidido** (agente, no [plano](plan.md))
- Generalização da tela de lançamento (adiada na 016): extrair o que ruídos e estações têm igual para `single_value_launch.dart`; resíduos ficam à parte. Commit próprio de refatoração, com os testes de ruídos inalterados.
- Sem mudança de schema; pendências por estação vêm de `pendingLaunches` recebendo as estações (nome e dias) e agrupando por estação.

**Pendente / dúvidas**
- Aprovação do plano e dos [protótipos](prototypes/README.md) pelo usuário antes de implementar.

## 2026-12-02 — plano e protótipos

**Feito**
- [plan.md](plan.md) escrito (domínio, dados, rotas, telas, testes, ordem em 7 passos); status → `planejada`. Protótipos em [prototypes/](prototypes/README.md): módulo, Painel, lançamento da ETE, da ETA e da ETA em dia sem medição prevista.
- C31 em `docs/06-perguntas-em-aberto.md`; linha 020 no índice `tasks/README.md`.

**Pendente / dúvidas**
- Aprovação do plano e dos protótipos pelo usuário.

## 2026-12-02 — passo 1: domínio de pendências e validação

**Feito**
- Plano e protótipos aprovados pelo usuário ("Aprovado, implemente"); status → `em andamento`.
- `PendingLaunch`/`PendingGroup` com `stationId` e `stationName`; `pendingLaunches` recebe `stations` e agrupa por estação (ETA só nos dias da vigência de cada dia; arquivada, ausente ou sem `stationId` não cobra); `groupPendingLaunches` agrupa e ordena por estação; `validateEntry` recusa negativo em ETE/ETA; `MeasurementContext.valueDecimals`. 693 testes verdes.

**Decidido** (desvio do plano)
- `stations` é parâmetro opcional (padrão vazio), não obrigatório: evita mexer em todos os chamadores; contexto com estação e sem estações simplesmente não cobra.
- Testes antigos de `pending_launch_test.dart` que usavam `effluent`/`water` só para variar frequência passaram a usar `noise`/`waste` (esses contextos agora exigem estação para cobrar).

## 2026-12-02 — passo 2: dados

**Feito**
- `LocalMeasurementRepository.watchPendingLaunches` junta as estações vivas e as vigências (`_stationsOf`) e as passa a `pendingLaunches`; `_watch` observa também `treatment_stations` e `treatment_station_schedules` (mesmo SQL único, D008).
- `FakeMeasurementRepository` recebe as estações do `FakeTreatmentStationRepository` (`allStations`) e reemite quando a estação muda.
- 5 testes novos no banco em memória: dias marcados, mudança de dias valendo daqui para frente, desativar/reativar/excluir, duas ETEs, reemissão.

## 2026-12-02 — passo 3: andaime compartilhado

**Feito**
- `single_value_launch.dart` (`SingleValueLaunch` + `LaunchSpec`): rascunho, descartar, "sem medição", salvar e navegação saíram da tela de ruídos, que virou só a configuração. Os testes de ruídos (16) seguem **sem nenhuma alteração** e verdes. Textos derivados de `periodNoun`/`itemNoun` (idênticos aos de antes para ruídos).
- `limitLabel` e `previousLabel` com formatador; `MeasurementInputRow` com `maxIntegerDigits` e `fieldWidth` (o antigo `fieldWidth` estático virou `defaultFieldWidth`). 700 testes verdes.

**Decidido**
- O rascunho inicial usa o formatador da spec (com duas casas, "8,35" não volta "8,4").
- Banner opcional e subtítulo do período entram na spec (ETA).

## 2026-12-02 — passo 4: tela de lançamento da estação

**Feito**
- `station_launch_screen.dart` (rota `AppRoutes.stationLaunch`, `medicao/:estacao?periodo=`), `stationLaunchParametersProvider` e `stationMeasurementsProvider`, `stationPeriodSubtitle` e `stationRowSubtitle`. A tela é uma `LaunchSpec` de estação sobre o andaime: duas casas, até seis dígitos, `formatMeasure`; ETA com dia da semana e aviso neutro (`StatusTone.closed`) no dia sem medição prevista; estados "desativada" (com "Abrir estação"), "não encontrada" e "sem parâmetros"; ação da faixa abre a estação (`push`).
- 12 testes de tela (ETE quinzenal: duas casas, faixa, anterior, descartar, sem medição, período pela rota; ETA: dia de medição, dia livre salvo; estados; fonte 2×) e 2 de rótulos. 712 verdes.

## 2026-12-02 — passo 5: módulo e Painel

**Feito**
- Módulo Ambiental: uma linha por estação ativa (nome, "ETE · quinzenal · 3 parâmetros", situação por `monitoringStatus` com "Nenhum parâmetro" quando vazia; toque abre a estação no período mais antigo) e "Estações e parâmetros" para o cadastro; sem estações ativas, a linha "ETE e ETA · Nenhuma estação cadastrada" de antes. `TODO(RF-AMB-07)` removido.
- Painel: filtro de ETE/ETA retirado; `launchRouteFor` abre `stationLaunch` com o período mais antigo; título "nome da estação · empresa"; desempate da ordem por estação. 715 testes verdes (novos: Painel com ETE, ETA só nos dias marcados e desativada; módulo com uma linha por estação, voltar e cadastro).
