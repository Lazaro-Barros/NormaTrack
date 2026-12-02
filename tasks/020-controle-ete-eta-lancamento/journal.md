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

## 2026-12-02 — passo 6: verificação no emulador e correções

**Feito** (emulador `Medium_Phone_API_37.0`, dados de teste preservados; sem mudança de schema)
- Antes: banco copiado para o scratchpad (`antes-020.sqlite`, v5, `quick_check` ok, 5 empresas, 2 estações, 7 medições). `flutter build apk --debug` + `adb install -r` (duas vezes: a segunda com as correções abaixo). O Android mostrou "Updating..." e um ANR do `system` logo após o install; "Wait" resolveu, não é erro do app.
- Painel: "ETE principal · Indústria Alfa Ltda" (1ª quinzena de dezembro, A lançar) e "SAAE de Jucas · Indústria Alfa Ltda" (01/12/2026, 1 dia atrasado). "Lançar" abre a estação no período.
- ETE: pH 8,75 com "Acima do limite (8,5)" (terceira casa recusada pelo campo), Vazão 1310,25 m³/dia, salvo "1ª quinzena de dezembro salva", valores voltam iguais com duas casas; parcial (Cal vazio) segue pendente no Painel.
- ETA: dia 01/12 (terça-feira) e 02/12 (quarta-feira); "Descartar alterações?" ao trocar de dia com valor digitado; próxima desabilitada no dia de hoje.
- Módulo Ambiental: linhas "ETE principal" e "SAAE de Jucas" com a situação e "Estações e parâmetros · 2 estações".
- Fonte 2,0: Painel, lançamento da ETE e módulo sem estouro no log; fonte de volta a 1,0.
- Depois: `quick_check` e `foreign_key_check` ok; as sete tabelas antigas e as de estações iguais, linha a linha; em `measurements` só as duas linhas novas (pH e Vazão de 2026-12-01).

**Decidido** (correções achadas no emulador)
- Campo de valor cortava "1310,25 m³/dia" (mostrava "0,25" na largura de 112): `LaunchSpec.fieldWidth` e 152 nas estações.
- Módulo com fonte 2,0: título e "parâmetros" quebravam no meio da palavra. `NavRow.stackTrailing` leva a situação para baixo do texto com fonte grande (opt-in, só na seção Automonitoramento, vale também para ruídos e resíduos); 2 testes novos no componente.
- Com fonte 2,0 o título da faixa de período ("1ª quinzena de dezembro") é cortado com reticências (`PeriodNavigator` limita a escala a 1,5 e usa uma linha); o intervalo embaixo e o leitor de tela (`MergeSemantics`) completam a informação. Mantido.

**Pendente / dúvidas**
- O aviso do dia sem medição prevista não apareceu no emulador (hoje, quarta, é dia de medição da estação de teste e dias futuros não lançam); coberto por teste de tela e de domínio.

## 2026-12-02 — fechamento

**Feito**
- Os 9 critérios de aceite atendidos (README). Status → `concluída` no README e no índice.
- Docs: `docs/03-dominio.md` (pendências por estação e lançamento), `docs/decisoes.md` (**D018**), `docs/05-roadmap.md` (ETE/ETA marcado; notificações seguem na 021), `docs/06-perguntas-em-aberto.md` (C31 implementado), `docs/07-design-system.md` (`MeasurementInputRow`, `NavRow.stackTrailing`, módulo, Painel, tela "Lançamento de estação").
- Wireframes aprovados copiados para `docs/design/wireframes/`: `LancamentoEte`, `LancamentoEta`, `LancamentoEtaDiaLivre` (novos), `ModuloAmbiental` e `Main` (substituídos).

**Como verificar**
- `dart format .`, `flutter analyze` e `flutter test` (717 testes); sem mudança de schema.
- No app: Empresa → Ambiental → "ETE principal" ou "SAAE de Jucas" (ou "Lançar" no Painel); lançar com duas casas, ver o aviso de faixa e navegar a ETA por dias.

**Pendente / dúvidas**
- C30 e C31 com a cliente.
- Task 021 (notificações de medição): `LaunchSpec` e as pendências por estação já dão a base; ver "Para a task 021" no journal da 017.
- Título da faixa de período cortado com reticências em fonte 2,0 (limite do `PeriodNavigator`, 1,5×), com o intervalo embaixo e leitor de tela completos.

**Refs:** commits 5d9ebb2, 154085f, 3e785a8, a66b4eb, e64a8ad, 4939c10, 86592f5 · [D018](../../docs/decisoes.md#d018--pendências-por-estação-e-lançamento-de-um-valor-por-linha)
