# Plano — 020 Controle da ETE/ETA: lançamento e pendências

Ponto de partida para quem for implementar. Leia antes o [README](README.md), o fim do [journal](journal.md), o [plano](../017-controle-ete-eta/plan.md) e o [journal](../017-controle-ete-eta/journal.md) da 017 (seção "Para a task 020"), e as telas de ruídos (`noise_launch_screen.dart`) e de resíduos da 014 e 016, que este plano segue de perto.

## Contexto do repositório (2026-12-02)

- Flutter 3.47.9; drift 2.35.0, Riverpod 3, go_router 17. **Nenhum pacote novo e nenhuma mudança de schema** (banco segue na v5).
- Domínio em `lib/features/measurements/domain/`: `TreatmentStation` (`weekdaysOn`, `chargesOn(MeasurementPeriod)`, `schedules`, `isArchived`), `pendingLaunches(...)`/`groupPendingLaunches(...)` em `pending_launch.dart` (hoje agrupam por empresa, contexto e frequência, sem estação), `validateEntry` em `measurement_validation.dart`.
- Dados: `LocalMeasurementRepository.watchPendingLaunches` lê parâmetros não arquivados, empresas e módulos; **não** lê estações. `_watch` observa `{_parameters, _measurements, _companies, _modules}` (o SQL `SELECT 1 AS measurements_changed` é único no app, D008: ao acrescentar tabelas, acrescente-as aqui, não crie um SQL novo). `stationFromRow(row, schedules)` em `station_mapper.dart`; o repositório de estações já tem `_schedulesOf`.
- Telas: `noise_launch_screen.dart` (415 linhas, `_Draft`, `PeriodNavigator`, `MeasurementInputRow`, `showSkipReasonSheet`), `launch_rows.dart` (`savedIn`, `rowsFor`, `previousMeasurement`), `monitoring_section.dart`, `pending_section.dart` (`launchRouteFor`), `dashboard_screen.dart` (filtra `usesStation` com `TODO(RF-AMB-07)`), `station_providers.dart` (`stationsProvider`, `stationParametersProvider`), `station_labels.dart` (`formatMeasure`, `stationSubtitle`, `weekdaysLabel`, `weekdayLongLabels`).
- Hoje: 2026-12-02 é quarta-feira; `testNow` dos testes de widget é 29/09/2026 (terça), `test/helpers/pump_app.dart`.
- Armadilhas (journals 013 a 017): `grep` do shell é ugrep (`command grep`); no zsh variável com espaços não separa em palavras; nunca `git checkout` num arquivo com alteração não commitada; testar fonte 2,0 (`textScaler`); `PopupMenuButton.onSelected` em vez de `onTap`; `StatusTone` só tem `overdue`, `dueSoon`, `ok`, `closed`; `FakeMeasurementRepository` (`test/helpers/`) reimplementa as pendências chamando `pendingLaunches` e precisa receber as estações.

## Decisões de negócio (usuário, 2026-12-02; C31)

- **ETA dia a dia**: a navegação da tela passa por todos os dias; no dia sem medição prevista a tela mostra o aviso "Sem medição prevista neste dia" e aceita lançamento, que é opcional e nunca cobra nem atrasa.
- **Atraso sem limite**: todo dia de medição sem valor, desde a data de início dos parâmetros, é pendência (como C26).
- Já decididos na 017 (C30): uma linha por estação no módulo e no Painel; "Lançar" abre a estação e o período; estação desativada não cobra.

## Generalização da tela de lançamento

**Decisão (agente): extrair o que ruídos e estações têm igual** (um valor por linha: rascunho, descartar alterações, "sem medição" por linha e no período, navegação por período, salvar) para `single_value_launch.dart`, e a tela de ruídos passa a ser uma configuração dele. Resíduos (dois valores por linha, um card por classe) ficam como estão.

- *Por quê:* a tela de estações seria uma cópia de 400 linhas da de ruídos, com as mesmas regras sutis (preservar a observação, descartar ao voltar, comparar rascunho com o salvo). Os 16 testes de ruídos protegem a extração, que vai num commit só de refatoração, antes de a tela nova existir.
- *Descartado:* generalizar também resíduos (par de valores e cards por classe mudam o `_Draft` e a lista; custo alto, ganho pequeno); copiar a tela (divergência futura).

## Domínio

### Pendências por estação (`pending_launch.dart`)

```dart
class PendingLaunch {
  // novos: String? stationId, String? stationName (null fora de ETE/ETA);
  // entram em ==, hashCode e toString.
}
class PendingGroup {
  String? get stationId => oldest.stationId;
  String? get stationName => oldest.stationName;
}

List<PendingGroup> groupPendingLaunches(Iterable<PendingLaunch> pending);
// chave: (companyId, context, frequency, stationId). Desempate da ordem:
// início do período, contexto, nome da estação (null antes), empresa, frequência, stationId.

List<PendingLaunch> pendingLaunches({
  required Iterable<MeasurementParameter> parameters,
  required Iterable<Measurement> measurements,
  required Iterable<TreatmentStation> stations,   // novo; vivas, de qualquer empresa; pode ser vazio
  required DateTime today,
});
```

Regras:

1. Parâmetro de contexto sem estação: igual a hoje.
2. Parâmetro de contexto com estação (`context.usesStation`): entra só se a estação dele (`stationId`) estiver em `stations` e **não arquivada**; sem estação na lista (excluída ou desconhecida) ou `stationId == null`, não cobra. Os grupos de `_pendingInGroup` passam a ser por `(companyId, context, frequency, stationId)`.
3. Um período de estação só cobra se `station.chargesOn(period)`: na ETA (diária) o dia tem de estar nos dias da vigência que valia **naquele dia** (`weekdaysOn(period.start)`); ETE sempre cobra. Período que não cobra é pulado (não vira pendente nem atrasado), mesmo sem medição.
4. O resto não muda: do período de início do parâmetro (`firstPeriod`) até o corrente; parcial continua pendente; `kind` = `toLaunch` no corrente e `overdue` antes; sem limite de dias.
5. Cada `PendingLaunch` leva `stationId` e `stationName` da estação (nome atual).

Custo: ETA diária percorre um período por dia desde o início; uma ETA com um ano de atraso gera ~365 itens por estação, sem problema.

### Validação (`measurement_validation.dart`)

- `validateEntry(entry, context)`: o valor deixa de poder ser negativo também em contextos com estação (`bad(v) = !v.isFinite || ((waste || context.usesStation) && v < 0)`). Ruídos não mudam (dB(A) fica como está, [suposição] C27).
- Casas decimais não são validadas no domínio (ponto flutuante): o campo limita (`DecimalInputFormatter(decimals: 2, maxIntegerDigits: 6)`).
- Aviso de faixa continua só aviso (`MeasurementParameter.check`); nunca bloqueia nem exige justificativa [suposição, C31].

### `MeasurementContext`

`int get valueDecimals`: `noise` 1, `waste` 1, `effluent` e `water` 2 (usado pelas telas de lançamento).

## Dados

`LocalMeasurementRepository.watchPendingLaunches` (sem mudança de assinatura): depois de montar a lista de parâmetros, carrega as estações vivas (`_stations` com `deletedAt` nulo) das empresas envolvidas e as vigências delas (`_schedules`, `deletedAt` nulo; mesma consulta do repositório de estações, `stationFromRow`) e passa `stations:` a `pendingLaunches`. `_watch` passa a observar também `_stations` e `_schedules` (arquivar, excluir ou mudar os dias de uma estação reemite as pendências). Só a abertura do módulo Ambiental importa para o contexto: o filtro de módulo habilitado já existe.

`FakeMeasurementRepository` (`test/helpers/`) recebe um construtor com `stations` (ou lê do `FakeTreatmentStationRepository`) e repassa a `pendingLaunches`.

## Rotas e provedores

- `AppRoutes.stationLaunch(String companyId, String stationId, {DateTime? period})` = `${module}/medicao/$stationId` + `?periodo=AAAA-MM-DD`. Rota irmã de `estacoes`, filha do módulo Ambiental (`parentNavigatorKey: rootKey`), para o "voltar" cair no módulo quando se chega por `context.go`.
- A ação da faixa (ícone `tune`, "Parâmetros da estação") faz `context.push(AppRoutes.station(...))`.
- `measurement_providers.dart`: `stationLaunchParametersProvider` (família `({String companyId, MeasurementContext context, String stationId})`, parâmetros do contexto filtrados pela estação, arquivados incluídos) e `stationMeasurementsProvider` (família `({String companyId, MeasurementContext context})`, `watchMeasurements`).

## Telas e componentes

### `single_value_launch.dart` (andaime)

`SingleValueLaunch` (`ConsumerStatefulWidget`) recebe `company`, `LaunchSpec spec` e `String? period`. Move para ele o que hoje é `_NoiseLaunch` e `_Draft`. `LaunchSpec` (classe imutável do mesmo arquivo):

| Campo | Ruídos | Estação |
|---|---|---|
| `title` / `subtitle` | "Ruídos" / empresa | nome da estação / empresa |
| `frequency` | semanal | `station.frequency` |
| `parameters`, `measurements` (`ProviderListenable<AsyncValue<List<…>>>`) | `noisePointsProvider`, `noiseMeasurementsProvider` | `stationLaunchParametersProvider`, `stationMeasurementsProvider` |
| `decimals`, `maxIntegerDigits`, `format` | 1, 4, `formatDecimal` | 2, 6, `formatMeasure` |
| `fallbackUnit` | `dB(A)` | `''` |
| `sectionTitle`, `itemNoun`, `fieldLabel(i, p)` | "Pontos de medição", "ponto", "Valor no ponto 1" | "Parâmetros", "parâmetro", "Valor de pH" |
| `actions` | ícone "Pontos de medição" (`go`) | ícone "Parâmetros da estação" (`push`) |
| `empty…` | os estados de hoje | "Estação sem parâmetros" (com "Abrir estação"), "Nenhum parâmetro neste período" |
| `bannerFor(period)` | — | aviso do dia sem medição prevista (ETA) |
| `periodSubtitle(period)` | `periodRange` | `periodRange`; diária: dia da semana por extenso |

Os textos de ruídos ficam **idênticos** aos de hoje (o refatoramento não muda teste de ruídos). Os de "sem medição" e "Descartar alterações?" saem de `itemNoun` e `periodNoun(frequency)` ("neste ponto" vira "neste parâmetro"; "nesta semana", "nesta quinzena", "neste mês", "neste dia").

O rascunho inicial usa `spec.format` (não `formatDecimal` fixo): com duas casas, "8,35" não pode voltar "8,4" e parecer alteração.

### `station_launch_screen.dart`

`StationLaunchScreen({companyId, slug, stationId, period})` dentro do `ModuleGate` (só Ambiental), como as demais:

- Acha a estação em `stationsProvider(companyId)` pelo id. Carregando: indicador; erro ou inexistente: `EmptyState` "Estação não encontrada"; arquivada: `EmptyState` "Estação desativada" com "Abrir estação" (`push` para o cadastro). Senão, `SingleValueLaunch` com a `LaunchSpec` de estação; título = nome, subtítulo = empresa.
- Período: da query `periodo` (`parseIsoDate`), senão o corrente; data futura vira o corrente (como ruídos). Frequência da estação.
- Aviso do dia sem medição prevista: `NoticeBanner(tone: StatusTone.closed, icon: Icons.info_outline, message: 'Sem medição prevista neste dia.', emphasis: ...)` quando `station.frequency == daily && !station.chargesOn(period)`; o texto é "Sem medição prevista neste dia. Lance só se o dia foi medido."
- Valor negativo não é digitável (o formatador não aceita "-"); o domínio recusa de qualquer forma ("Valor inválido").

### Rótulos (`measurement_labels.dart`, `station_labels.dart`)

- `limitLabel(p, value, {String Function(double) format = formatDecimal})` e `previousLabel(m, {format})` ganham o formatador; estações passam `formatMeasure`.
- `periodSubtitle(period)` (diária → `weekdayLongLabels`, demais → `periodRange`).
- `stationRowSubtitle(s, activeParameters)`: "ETE · quinzenal · 3 parâmetros", "ETA · segunda a quinta · 3 parâmetros".

### `MeasurementInputRow` (`lib/app/widgets/`)

Parâmetros novos, compatíveis: `maxIntegerDigits` (padrão 4) repassado ao `DecimalInputFormatter`, e `fieldWidth` por instância (padrão 112; a tela de estações usa 144 para "1310,25 m³/dia"). Testes no componente.

### Módulo Ambiental (`monitoring_section.dart`)

Para cada estação **ativa** (ordem do repositório: ETE antes de ETA, nome), uma `row` com ícone `water_drop_outlined`, título = nome, subtítulo `stationRowSubtitle`, situação por `monitoringStatus(pendências da estação, parâmetros ativos, frequency: s.frequency, emptyLabel: 'Nenhum parâmetro')` e toque `context.go(AppRoutes.stationLaunch(companyId, s.id, period: oldest(pendências)))`. Depois delas, a linha "Estações e parâmetros" (ícone `tune`, "n estações") para `AppRoutes.stations`. **Sem estação ativa:** só a linha "ETE e ETA · Nenhuma estação cadastrada" que existe hoje. Remove o `TODO(RF-AMB-07)`. Precisa dos parâmetros ativos de cada estação: `stationParametersProvider` para `effluent` e `water`.

### Painel (`dashboard_screen.dart`, `pending_section.dart`)

- Tira o filtro `!p.context.usesStation` (e o `TODO`).
- `launchRouteFor`: estação → `AppRoutes.stationLaunch(g.companyId, g.stationId!, period: g.oldest.period.start)`.
- Título da linha: `${g.stationName ?? g.context.label} · ${empresa}`; ícone de gota; subtítulo `pendingPeriodLabel` (diária: a data).

## Valores de referência

| Texto | Quando |
|---|---|
| "A lançar" / "n dias atrasados" / "Em dia" / "Nenhum parâmetro" | situação da estação no módulo |
| "Sem medição prevista neste dia." + "Lance só se o dia foi medido." | ETA, dia fora dos dias da vigência |
| "Estação desativada", "Estação não encontrada", "Estação sem parâmetros" | estados da tela |
| "Estações e parâmetros" | linha do cadastro no módulo |
| `Valor inválido` / `Informe o motivo` | erros de campo (como ruídos) |

## Testes (por arquivo)

- `domain/pending_launch_test.dart`: estação como grupo próprio com nome; ETE semanal/quinzenal/mensal cobra todos os períodos; ETA só nos dias marcados (seg a qui: sexta, sábado e domingo não cobram nem atrasam); **vigência**: dias mudados em 2026-11-20 (antes seg a sex, depois seg a qui) cobram a sexta de 2026-11-13 e não a de 2026-11-27; estação arquivada, estação ausente da lista (excluída) e `stationId` nulo não cobram; duas estações da mesma empresa e tipo geram dois grupos; parcial continua pendente; atraso de 40 dias sem limite; `groupPendingLaunches` agrupa por estação e ordena; dados do parâmetro sem estação iguais aos de hoje (testes atuais ajustados com `stations: const []`).
- `domain/measurement_validation_test.dart`: negativo recusado em `effluent` e `water`, aceito em `noise`; zero aceito.
- `data/local_measurement_repository_test.dart`: pendências de ETA com dias e vigência no banco em memória; arquivar a estação, excluir a estação e mudar os dias reemitem a lista; ETE de outra empresa; módulo Ambiental desabilitado.
- `presentation/measurement_labels_test.dart` e `station_labels_test.dart`: formatadores com duas casas, `periodSubtitle`, `stationRowSubtitle`.
- `test/app/widgets/measurement_input_row_test.dart` (onde já houver; senão criar): `maxIntegerDigits` e `fieldWidth`.
- `presentation/noise_launch_screen_test.dart`: **sem mudança** depois da extração (critério do passo).
- `presentation/station_launch_screen_test.dart` (novo): ETE quinzenal (faixa "1ª quinzena de dezembro", salvar com "Quinzena salva" ["1ª quinzena de dezembro salva"], valores com duas casas voltam iguais, apagar, anterior, aviso de faixa com duas casas, "sem medição" por parâmetro e no período, descartar alterações ao trocar de período e ao voltar, próxima desabilitada no período corrente); ETA (data e dia da semana, dia a dia, aviso no dia fora dos dias e lançamento aceito, sem aviso no dia marcado); estado "desativada", "não encontrada", "sem parâmetros"; ação da faixa abre a estação; fonte 2,0 sem estouro.
- `presentation/module_screen_test.dart` (módulo): uma linha por estação com a situação certa (A lançar, atrasada, em dia, "Nenhum parâmetro"), toque abre o período mais antigo, desativada não aparece, "Estações e parâmetros" abre o cadastro, sem estações a linha antiga.
- `presentation/dashboard_screen_test.dart`: linhas por estação, "Lançar" abre a estação no período e voltar retorna ao Painel; ETA fora dos dias não aparece.

## Ordem de implementação (um commit por passo)

Todos com `dart format .`, `flutter analyze` e `flutter test` verdes, `git push origin main` e a mensagem `… [task 020, RF-AMB-07]`.

1. Domínio: `stationId`/`stationName` em `PendingLaunch`/`PendingGroup`, `pendingLaunches` e `groupPendingLaunches` por estação, validação de não negativo, `valueDecimals`; testes de domínio. Os chamadores passam `stations: const []` até o passo 2.
2. Dados: `watchPendingLaunches` com estações e vigências, observação das tabelas, `FakeMeasurementRepository`; testes do repositório.
3. Refatoração: `single_value_launch.dart` e `LaunchSpec`; a tela de ruídos vira configuração; `limitLabel`/`previousLabel` com formatador; `MeasurementInputRow` com `maxIntegerDigits`/`fieldWidth`. Testes de ruídos **iguais**.
4. Tela de lançamento da estação: rota, provedores, rótulos, aviso do dia da ETA, estados; testes de tela.
5. Módulo e Painel: linhas por estação, `launchRouteFor`, tirar o filtro; testes.
6. Verificação no emulador e correções (não há migração; copiar mesmo assim o banco antes de instalar).
7. Fechamento: critérios, journal, status, índice, `docs/03-dominio.md` (pendências por estação), `docs/05-roadmap.md`, `docs/06-perguntas-em-aberto.md` (C31), `docs/07-design-system.md` (telas, `MeasurementInputRow`), wireframes aprovados em `docs/design/wireframes/` (`LancamentoEte`, `LancamentoEta`, `LancamentoEtaDiaLivre`; `ModuloAmbiental` e `Main` substituídos), decisão nova em `docs/decisoes.md` (**D018**, só se a extração do andaime merecer: avaliar no fechamento).

## Como verificar

`dart format .`, `flutter analyze`, `flutter test`. No emulador (`Medium_Phone_API_37.0`; nunca `pm clear`, desinstalar ou `flutter install`; `flutter build apk --debug` e `adb install -r`): Indústria Alfa Ltda → Ambiental: "ETE principal" (quinzenal) e "SAAE de Jucas" (ETA), dados de teste da 017; lançar a quinzena com duas casas, ver o aviso de faixa do pH (6,0 a 8,5), navegar a ETA por dias e conferir o dia sem medição prevista; Painel: linhas e "Lançar"; fonte do sistema 2,0 e de volta a 1,0.

## Suposições (todas em C31)

- **[suposição]** Estação desativada: sem linha no módulo; a rota abre "Estação desativada" (não lança nem lê).
- **[suposição]** Faixa só avisa; não exige justificativa.
- **[suposição]** Até seis dígitos inteiros e duas casas no valor lançado.
- **[suposição]** Dia da ETA que passou a não ser de medição (mudança de dias) deixa de cobrar só do dia da mudança em diante (vigência); o passado fica como estava.
- **[suposição]** Parâmetro novo numa estação com histórico cobra do período do cadastro em diante (já era o caso).

## Riscos e alternativas descartadas

- Extração do andaime mexe numa tela que funciona: mitigada por commit próprio, testes de ruídos inalterados e verificação no emulador.
- `pendingLaunches` ganha parâmetro obrigatório: todos os chamadores (repositório, fake, testes) ajustados no passo 1.
- Descartado: gravar a pendência da ETA (continua calculada, D015); notificar nesta task (021); tela de lançamento com uma linha por estação dentro de uma só tela (vários cards de estação): o usuário pediu uma linha por estação abrindo a estação.
