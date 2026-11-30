# Plano — 017 Estações de ETE e ETA e seus parâmetros

Ponto de partida para quem for implementar. Leia antes o [README](README.md) (escopo e critérios), o fim do [journal](journal.md) (respostas do usuário) e, no código, a base de medições da task 013 e as telas de tipos de resíduo da task 016, que este plano segue de perto.

## Contexto do repositório (2026-11-30)

- Flutter 3.47.9; drift 2.35.0, Riverpod 3, go_router 17. **Nenhum pacote novo.**
- Banco na **v4** (`AppDatabase.currentSchemaVersion = 4`, `lib/core/database/app_database.dart`, `stepByStep(... from3To4)`). `build.yaml`: `schema_dir: drift_schemas/`, `test_dir: test/core/database/`. `make-migrations` gera o schema JSON, os steps e `schema_vN.dart`; o teste com dados em `test/core/database/app/migration_test.dart` é escrito à mão.
- Base genérica (D015, D016) em `lib/features/measurements/`: `MeasurementContext` (`noise`, `waste`, `effluent`, `water`), `MeasurementFrequency` (daily, weekly, biweekly, monthly), `MeasurementPeriod`, `MeasurementParameter`/`Input`, `Measurement`/`MeasurementEntry`, `measurement_validation.dart`, `pending_launch.dart`, `MeasurementRepository` e `LocalMeasurementRepository`. Há `TODO(RF-AMB-07)` em `measurement_context.dart` (dois) e em `pending_section.dart` (um).
- **Nenhuma tela cria parâmetros de `effluent`/`water`.** O banco do emulador não tem nenhum (conferido em 2026-11-30: só `noise` e `waste`).
- Modelos de tela: `waste_types_screen.dart` + `waste_type_sheet.dart` (task 016), `noise_points_screen.dart`, `ModuleGate`, `MonitoringSection`. Widgets em `lib/app/widgets/` (`SectionCard`, `NavRow`, `AppTextField`, `AppSegmentedField`, `FieldParts`, `EmptyState`, `DestructiveButton`, `showConfirmDialog`, `BandTitle`).
- Cascata da empresa: `LocalCompanyRepository._deleteMeasurements`. Backup (D014): `_tablesByVersion` e a lista `changeTables` em `lib/features/backup/data/local_backup_service.dart`.
- Testes de widget: `test/helpers/pump_app.dart` (relógio `testNow` = 29/09/2026, terça) com repositórios falsos.
- Armadilhas (journals 013–016): `grep` do shell é ugrep (use `command grep`); no zsh variável com espaços não separa em palavras; nunca `git checkout` num arquivo com alteração não commitada; fonte de teste estoura linhas com `textScaler` 2.0 (testar); `PopupMenuButton.onSelected` em vez de `onTap`.

## Divisão do RF-AMB-07 (decidida com o usuário)

| Task | Entrega |
|---|---|
| **017 (esta)** | Estações, dias da ETA, parâmetros por estação, migração v5, backup, telas de cadastro e a entrada no módulo |
| 020 | Pendências por estação (com os dias da ETA), tela de lançamento, linhas por estação no módulo e no Painel |
| 021 | Notificações de medição (RF-AMB-08) |

A 020 e a 021 vêm **antes** da 018. O que o usuário já decidiu para elas está no [journal](journal.md) e em C30.

**Generalizar a tela de lançamento** (adiado na 016 para o RF-AMB-07): avaliado, a decisão fica para o plano da 020, que é quem cria a tela. Recomendação desta task: na 020, extrair o que ruídos e ETE/ETA têm igual (um valor por linha com `MeasurementInputRow`: rascunho, descartar alterações, "sem medição", salvar) para um andaime compartilhado, deixando resíduos (dois valores) como está. Nada disso muda nesta task.

## Decisões de modelo

- Uma **estação** (`TreatmentStation`) é de um tipo (`effluent` = ETE, `water` = ETA, o mesmo `MeasurementContext`), tem nome e frequência. ETE: semanal, quinzenal ou mensal; ETA: sempre diária.
- A frequência é **da estação**; cada parâmetro dela grava a mesma frequência (a base de períodos e pendências continua lendo do parâmetro).
- Cada produto químico é **um parâmetro** (nome = produto, unidade kg, L…); não há tabela de produtos.
- Os **dias da ETA** têm vigência: cada mudança vale a partir do dia em que foi feita e o passado não muda. Guardados numa tabela filha, uma linha por vigência (como D011).
- Ao criar a estação, os parâmetros padrão são criados na mesma transação.

## Valores de referência

`MeasurementContext` ganha `bool get usesStation` (`effluent`, `water`). `frequencies` passa a:

| Contexto | usesStation | frequencies |
|---|---|---|
| `noise` | não | `[weekly]` |
| `waste` | não | `[weekly, monthly]` |
| `effluent` | sim | `[weekly, biweekly, monthly]` |
| `water` | sim | `[daily]` |

Rótulo curto do tipo, getter novo `String? get stationLabel`: `effluent` → "ETE", `water` → "ETA", demais `null`.

`Weekdays` (`domain/weekdays.dart`): conjunto de dias, `mask` com bit 0 = segunda … bit 6 = domingo (`1 << (DateTime.weekday - 1)`). `all` = 127, `none` = 0.

Parâmetros padrão (`domain/station_defaults.dart`, na ordem; **[suposição]** unidades):

| Tipo | Nome | Unidade | Mín. | Máx. |
|---|---|---|---|---|
| ETE | pH | — | 6 | 8 |
| ETE | Vazão | m³/dia | — | — |
| ETA | pH | — | — | — |
| ETA | Cloro | mg/L | — | — |
| ETA | Turbidez | uNT | — | — |

## Domínio e contratos

```dart
// weekdays.dart
@immutable
class Weekdays {
  const Weekdays._(this.mask);
  factory Weekdays(Iterable<int> days);      // DateTime.monday..sunday; fora disso ArgumentError
  factory Weekdays.fromMask(int mask);       // 0..127; fora disso ArgumentError
  static const none = Weekdays._(0);
  static const all = Weekdays._(127);
  final int mask;
  bool get isEmpty;
  bool contains(int weekday);
  List<int> get days;                        // ordem segunda → domingo
  // ==, hashCode, toString
}

// treatment_station.dart
@immutable
class StationSchedule { const StationSchedule({required DateTime startDate, required Weekdays weekdays}); }

@immutable
class TreatmentStationInput {
  const TreatmentStationInput({required this.name, required this.frequency, this.weekdays = Weekdays.none});
}

@immutable
class TreatmentStation {
  // id, companyId, context, name, frequency,
  // schedules (ordem crescente de startDate; vazia na ETE; lista imutável),
  // archivedAt?, createdAt, updatedAt
  bool get isArchived;
  Weekdays get weekdays;                     // da última vigência; none sem vigência
  Weekdays weekdaysOn(DateTime date);        // última vigência com startDate <= data; none antes da primeira
  bool chargesOn(MeasurementPeriod period);  // diária: weekdaysOn(start).contains(start.weekday); demais: true
  TreatmentStationInput toInput();
}

// station_validation.dart
enum StationField { name, frequency, weekdays }
enum StationFieldErrorType { required, invalid, duplicate, locked }
class StationFieldError { field, type }
TreatmentStationInput normalizeStationInput(TreatmentStationInput input); // nome sem espaços sobrando
List<StationFieldError> validateStation(TreatmentStationInput input, MeasurementContext context);

// treatment_station_repository.dart
abstract interface class TreatmentStationRepository {
  /// Não excluídas; arquivadas só com [includeArchived]. Ordem: contexto
  /// (ETE antes de ETA), nome sem acento/caixa, id.
  Stream<List<TreatmentStation>> watchStations(String companyId, {bool includeArchived = false});
  Future<TreatmentStation?> findStation(String id);          // null se não existe ou excluída
  Future<TreatmentStation> createStation(String companyId, MeasurementContext context,
      TreatmentStationInput input, {required DateTime today});
  Future<TreatmentStation> updateStation(String id, TreatmentStationInput input, {required DateTime today});
  Future<void> archiveStation(String id);                    // idempotente
  Future<void> unarchiveStation(String id);                  // idempotente
  Future<void> deleteStation(String id);
}
```

Em `measurement_repository.dart`, dentro da hierarquia `MeasurementException`: `StationValidationException(List<StationFieldError> errors)` e `StationNotFoundException(String id)`.

`MeasurementRepository.createParameter(companyId, context, input, {String? stationId})` e `MeasurementParameter.stationId` (`String?`, em `==`, `hashCode`, `toString`; não entra no `Input`, não muda depois).

## Regras de implementação

Validação da estação (`validateStation`, depois de normalizar):
- `name` vazio → `name/required`.
- `frequency` fora de `context.frequencies` → `frequency/invalid`.
- `water`: `weekdays` vazio → `weekdays/required`. `effluent`: `weekdays` não vazio → `weekdays/invalid`.
- Contexto sem estação (`noise`, `waste`) em `createStation` → `ArgumentError`.
- Nome repetido (sem acento/caixa) entre estações não excluídas da mesma empresa **e do mesmo tipo**, arquivadas incluídas → `name/duplicate`. **[suposição]**

Repositório de estações (cada escrita numa transação; timestamps do `Clock`, UUID do `IdGenerator`):
- `createStation`: empresa viva (`CompanyNotFoundException`) com o módulo Ambiental habilitado (`MeasurementModuleNotEnabledException`); arquivada pode. Grava a estação; na ETA, a primeira vigência com `startDate` = `today`; cria os parâmetros padrão (posições 0, 1, …; `startDate` = `today`; frequência da estação).
- `updateStation`: o tipo não muda. Sem mudança nenhuma → não grava. Frequência diferente com qualquer medição viva em parâmetro da estação → `frequency/locked`; sem medições, grava na estação **e** em todos os parâmetros não excluídos dela (`updatedAt` dos que mudaram).
- Dias (ETA), só quando `input.weekdays != station.weekdays`: excluir logicamente as vigências com `startDate > today` (relógio atrasado); se há vigência com `startDate == today`, atualizá-la; senão, inserir uma com `startDate = today`. As anteriores não mudam. A estação ganha `updatedAt` novo.
- `archiveStation`/`unarchiveStation`: só `archivedAt`/`updatedAt` da estação; parâmetros não mudam.
- `deleteStation`: exclusão lógica das medições, parâmetros, vigências e da estação.
- Excluir a **empresa** também exclui logicamente vigências e estações (em `LocalCompanyRepository`).
- Inexistente ou excluída → `StationNotFoundException`.

Parâmetros (`LocalMeasurementRepository` e o fake):
- `createParameter` em contexto com estação: `stationId` nulo → `ArgumentError`; estação inexistente/excluída → `StationNotFoundException`; de outra empresa ou outro contexto → `ArgumentError`. Contexto sem estação com `stationId` → `ArgumentError`.
- `input.frequency` diferente da frequência da estação (criar e editar) → `frequency/invalid`.
- Nome repetido e posição são por **estação** (nos outros contextos, como hoje: empresa + contexto).
- Estação arquivada aceita parâmetro novo.
- `validateParameter` não muda de forma: a restrição de frequência vem de `context.frequencies`; limites continuam opcionais (mínimo ≤ máximo), sem classe.
- `reorderParameters` não muda (a UI não reordena parâmetros de estação).

Entradas (`validateEntry` de ETE/ETA, valor não negativo) e pendências ficam para a 020. **Até lá o Painel esconde os grupos de contextos com estação** (`dashboard_screen.dart`: filtrar `!p.context.usesStation` antes de `groupPendingLaunches`, com `// TODO(RF-AMB-07): task 020`).

## Dados e migração v4 → v5

Em `lib/features/measurements/data/station_tables.dart`, ambas com `EntityColumns`:

| Tabela (classe, linha) | Coluna | Tipo | Nulo | Observação |
|---|---|---|---|---|
| `treatment_stations` (`TreatmentStations`, `TreatmentStationRow`) | `company_id` | TEXT FK `companies.id` | não | |
| | `context` | TEXT | não | `effluent` \| `water` |
| | `name` | TEXT | não | |
| | `frequency` | TEXT | não | `MeasurementFrequency.code` |
| | `archived_at` | DATETIME (texto) | sim | |
| `treatment_station_schedules` (`TreatmentStationSchedules`, `TreatmentStationScheduleRow`) | `station_id` | TEXT FK `treatment_stations.id` | não | |
| | `start_date` | TEXT (`DateOnlyConverter`) | não | |
| | `weekdays` | INTEGER | não | `Weekdays.mask` |

Índices:
- `treatment_stations_company`: `(company_id, context) WHERE deleted_at IS NULL`.
- `treatment_station_schedules_station_start`: **único** `(station_id, start_date) WHERE deleted_at IS NULL`.

Coluna nova em `measurement_parameters` (declarada por último): `station_id` TEXT nulo, `references(TreatmentStations, #id)`.

```dart
// Task 017: estações de ETE/ETA, dias da ETA e vínculo do parâmetro.
from4To5: (m, schema) async {
  await m.createTable(schema.treatmentStations);
  await m.createTable(schema.treatmentStationSchedules);
  await m.createIndex(schema.treatmentStationsCompany);
  await m.createIndex(schema.treatmentStationSchedulesStationStart);
  await m.addColumn(
    schema.measurementParameters,
    schema.measurementParameters.stationId,
  );
},
```

(SQLite aceita `ADD COLUMN … REFERENCES` com padrão nulo.)

```bash
dart run build_runner build --delete-conflicting-outputs
dart run drift_dev make-migrations
```

Parâmetros `effluent`/`water` sem estação num banco antigo não são convertidos: nenhuma tela os criava. Ficam no banco, sem aparecer.

Backup: `_tablesByVersion[5] = ['treatment_stations', 'treatment_station_schedules']`; as duas entram em `changeTables` quando `version >= 5`.

## Arquivos

| Camada | Arquivo (`lib/features/measurements/…`) | Conteúdo |
|---|---|---|
| domain | `weekdays.dart`, `treatment_station.dart`, `station_validation.dart`, `station_defaults.dart`, `treatment_station_repository.dart` (novos) | acima |
| domain | `measurement_context.dart`, `measurement_parameter.dart`, `measurement_repository.dart` | `usesStation`, `stationLabel`, frequências, `stationId`, exceções |
| data | `station_tables.dart`, `station_mapper.dart`, `local_treatment_station_repository.dart` (novos; `treatmentStationRepositoryProvider`; consulta-gatilho própria `SELECT 1 AS stations_changed`, D008) | |
| data | `measurement_tables.dart`, `measurement_mapper.dart`, `local_measurement_repository.dart` | `station_id` |
| presentation | `station_providers.dart`, `station_labels.dart`, `stations_screen.dart`, `station_sheet.dart`, `station_screen.dart`, `station_parameter_sheet.dart` (novos) | |
| presentation | `monitoring_section.dart` | linha "ETE e ETA" |
| outros | `lib/app/widgets/app_multi_choice_field.dart` (novo), `lib/app/router.dart`, `lib/features/deadlines/presentation/dashboard_screen.dart`, `lib/features/companies/data/local_company_repository.dart`, `lib/features/backup/data/local_backup_service.dart`, `lib/core/database/app_database.dart` | |

## Interface

Protótipos em [prototypes/](prototypes/README.md) (aprovar antes de implementar). Segue `docs/07-design-system.md`.

### Rotas

`AppRoutes.stations(companyId)` → `…/modulos/ambiental/estacoes`; `AppRoutes.station(companyId, stationId)` → `…/estacoes/<id>`. Filhas de `modulos/:modulo` (`estacoes`, com `:estacao` como filha), `parentNavigatorKey: rootKey`. As duas telas passam pelo `ModuleGate` com `only: ModuleType.environmental`.

### Componente novo: `AppMultiChoiceField<T>`

Escolha de várias opções num formulário ou sheet, com o layout do `AppTextField`: rótulo acima (`*` se obrigatório), `FilterChip` do tema num `Wrap` (espaço `AppSpacing.sm`, toque de 48), erro com ícone (`FieldParts.error`) e ajuda abaixo.

```dart
const AppMultiChoiceField<T>({
  required String label, bool required = false,
  required Map<T, String> options,          // valor → rótulo, na ordem
  Map<T, String>? semanticLabels,           // "Seg" lido como "segunda-feira"
  required Set<T> selected,
  required ValueChanged<Set<T>>? onChanged, // null desabilita
  String? helperText, String? errorText,
});
```

Selecionado: fundo `primary`, texto e marca `onPrimary` (o componente fixa a cor do rótulo por estado, porque o `chipTheme.labelStyle` não muda sozinho).

### "ETE e ETA" (`stations_screen.dart`)

- `BandTitle('ETE e ETA', subtitle: empresa)`.
- `SectionCard` "ETE · efluentes" e "ETA · água" (só as que têm estações ativas; legenda com a contagem), um `NavRow` por estação: título = nome; subtítulo "Semanal · 3 parâmetros" / "Todos os dias · 3 parâmetros" / "Segunda a sexta · 1 parâmetro" (conta os ativos). Depois "Desativadas" (subtítulo "ETA · Todos os dias"). Tocar abre a tela da estação.
- FAB "Nova estação". Vazio: `EmptyState` (`Icons.water_drop_outlined`, "Nenhuma estação cadastrada", "Cadastre as estações de tratamento de efluentes (ETE) e de água (ETA) da empresa.", "Cadastrar estação").
- Criar: SnackBar "Estação cadastrada" e `push` para a tela da estação.

### Sheet da estação (`station_sheet.dart`)

Título "Nova estação" / "Editar estação". Campos:
1. **Tipo*** (`AppSegmentedField` "ETE" | "ETA", sem escolha inicial; desabilitado na edição). Ajuda: sem escolha "ETE trata o que sai da fábrica; ETA, a água que entra."; ETE "Tratamento de efluentes. Já vem com pH (6 a 8) e Vazão."; ETA "Tratamento de água. Já vem com pH, Cloro e Turbidez." Na edição, só a primeira frase. Erro "Escolha o tipo".
2. **Nome*** (hint "Ex.: ETE principal" / "Ex.: SAAE de Jucás"). Erros "Informe o nome", "Já existe uma ETE com esse nome" / "…uma ETA…".
3. ETE: **Frequência** (`AppSegmentedField` Semanal | Quinzenal | Mensal, padrão semanal **[suposição]**; travada com lançamentos, ajuda "Não dá para mudar: já há lançamentos.").
4. ETA: **Dias de medição*** (`AppMultiChoiceField` Seg Ter Qua Qui Sex Sáb Dom, todos marcados no cadastro **[suposição]**). Ajuda: cadastro "Nos dias não marcados o app não cobra lançamento."; edição "A mudança vale a partir de hoje.". Erro "Marque pelo menos um dia".
5. Edição: Desativar/Reativar e Excluir (confirmação "Excluir estação?" / "Os parâmetros e lançamentos dela também serão excluídos. Isso não pode ser desfeito."). Rodapé "Salvar".

Padrão de `openWasteTypeSheet`: a sheet recebe `onSave` que devolve os erros por campo (a sheet fica aberta) e as ações fecham a sheet para quem chamou executar. SnackBars "Estação cadastrada / atualizada / desativada / reativada / excluída".

### Tela da estação (`station_screen.dart`)

- `BandTitle(estação.name, subtitle: empresa)`, ação `Icons.edit_outlined` "Editar estação". Excluída pela sheet → `pop` para a lista.
- `SectionCard` "Parâmetros" (legenda com a contagem dos ativos; descrição "ETE · lançamento semanal" ou "ETA · lançamento diário, segunda a sexta"), um `NavRow` por parâmetro ativo: subtítulo "mg/L · sem limite", "Limite 6,0 a 8,0", "kg · limite máximo 50,0", "mg/L · limite mínimo 0,2", "Sem limite". Depois "Desativados".
- FAB "Novo parâmetro". Sem nenhum parâmetro: `EmptyState` (`Icons.science_outlined`, "Nenhum parâmetro", "Cadastre o que a estação mede e os produtos químicos usados.", "Cadastrar parâmetro"). Só desativados: card "Parâmetros" não aparece, só "Desativados".
- Estação inexistente (ou de outra empresa): `EmptyState` "Estação não encontrada".

### Sheet do parâmetro (`station_parameter_sheet.dart`)

"Novo parâmetro" / "Editar parâmetro": **Nome*** (hint "Ex.: Cal"; ajuda "Para produto químico, use o nome do produto."), **Unidade** (hint "Ex.: kg, L, mg/L"; opcional), **Limite mínimo** e **Limite máximo** (opcionais, `DecimalInputFormatter(decimals: 2)` **[suposição]**, ajuda no máximo "Opcional. Fora da faixa, o lançamento mostra um aviso."). Erros: "Informe o nome", "Já existe um parâmetro com esse nome", no máximo "Precisa ser maior ou igual ao mínimo". Edição: Desativar/Reativar e Excluir ("Excluir parâmetro?" / "Os lançamentos dele também serão excluídos. Isso não pode ser desfeito."). Salvar mantém `startDate` e frequência na edição; no cadastro `startDate` = hoje e frequência da estação.

### Módulo Ambiental

`MonitoringSection` ganha, por último, `NavRow` "ETE e ETA" (`Icons.water_drop_outlined`): subtítulo "1 estação" / "2 estações" (ativas); sem estações ativas, situação neutra "Nenhuma estação cadastrada". Abre `AppRoutes.stations`. (A 020 troca por uma linha por estação.)

### Providers e rótulos

`stationsProvider(companyId)` (com arquivadas) e `stationParametersProvider((companyId, context))` (com arquivados; a tela filtra por `stationId`). `station_labels.dart`: `weekdaysLabel` (127 "Todos os dias", 31 "Segunda a sexta", 63 "Segunda a sábado", senão "Seg, qua, sex"), `stationSubtitle(station, activeCount)`, `stationDescription(station)`, `parameterCount(n)`, `stationCount(n)`, `formatMeasure(double)` (até 2 casas, no mínimo 1: "6,0", "0,25"), `stationParameterSubtitle(p)`.

## Ordem de implementação e commits

Direto na `main`; cada passo com `dart format .`, `flutter analyze` e `flutter test` verdes, commit e `git push origin main`. Mensagens com `[task 017, RF-AMB-07]` (+ `RNF-04` no backup). Journal atualizado a cada passo; status → `em andamento` no passo 1.

1. `feat(estacoes): domínio de estações e dias da ETA` — arquivos de domínio novos, `MeasurementContext` (tipos de estação e frequências, de que a validação depende), exceções e testes.
2. `feat(estacoes): tabelas, migração v4 → v5 e repositórios` — `stationId` no parâmetro, tabelas, `make-migrations`, `from4To5`, repositórios, fakes, cascata, backup, filtro do Painel e testes.
3. `feat(widgets): AppMultiChoiceField` — widget, teste, `docs/07-design-system.md`.
4. `feat(estacoes): cadastro de estações e parâmetros` — rotas, providers, rótulos, telas, sheets, linha no módulo, testes.
5. Verificação no emulador; correções como `fix(estacoes): …`.
6. `docs(estacoes): fechamento da task 017` — README, journal, índice, `docs/02` (RF-AMB-07), `docs/03` (estações, vigência), `docs/04`, `docs/decisoes.md` (**D017** estações), `docs/05`, `docs/06` (C30), `docs/07` (telas e componente), wireframes aprovados em `docs/design/wireframes/` (`Estacoes`, `EstacaoSheet`, `EstacaoEteSheet`, `Estacao`, `ParametroSheet`, `ModuloAmbiental`, com os links ajustados).

O backup entra no passo 2 junto das tabelas, para nenhum commit publicar uma v5 cujo backup não é conferido.

## Testes por arquivo

Exemplos: "Indústria Alfa Ltda"; hoje 2026-11-26 (quinta) nos testes de repositório; 29/09/2026 nos de widget.

| Arquivo (`test/…`) | Casos |
|---|---|
| `features/measurements/domain/weekdays_test.dart` | máscara (seg = 1, dom = 64, seg–sex = 31, todos = 127), `contains`, `days` em ordem, fora de faixa lança, igualdade |
| `…/domain/treatment_station_test.dart` | `weekdaysOn` com vigências 16/11 (todos) e 26/11 (seg–sex): 15/11 nenhum, 22/11 (dom) todos, 26/11 seg–sex; `chargesOn` diário (28/11 sábado não, 22/11 domingo sim) e semanal sempre |
| `…/domain/station_validation_test.dart` | nome vazio/normalizado; ETE diária inválida; ETA semanal inválida; ETA sem dias; ETE com dias; padrões (nomes, unidades, pH 6–8 só na ETE) |
| `…/domain/enums_test.dart` (existente) | `usesStation`, `stationLabel`, novas frequências |
| `…/domain/measurement_validation_test.dart` (existente) | ETE diária e ETA semanal → `frequency/invalid` |
| `…/data/local_treatment_station_repository_test.dart` | criar ETE e ETA com padrões e vigência; erros de empresa/módulo/contexto; duplicado por tipo (ETE e ETA com o mesmo nome valem); sem mudança não grava; frequência muda e propaga; travada com medição; dias: mudança hoje cria vigência, segunda mudança no mesmo dia atualiza, vigência futura é excluída; arquivar; excluir em cascata; stream ordenado e reagindo |
| `…/data/local_measurement_repository_test.dart` (existente) | parâmetros de ETE passam a criar estação antes; sem `stationId`, estação inexistente, de outra empresa, `stationId` em ruído; frequência diferente da estação; nome repetido só na mesma estação; posição por estação |
| `features/companies/data/local_company_repository_test.dart` | excluir empresa exclui estações e vigências |
| `core/database/app/migration_test.dart` | `v4 → v5` com dados (empresa, parâmetro de resíduo, medição): linhas iguais, `station_id` nulo, tabelas novas vazias |
| `core/database/schema_test.dart` | índices novos |
| `features/backup/data/local_backup_service_test.dart` | v4 restaura e migra; v5 ida e volta com estação, vigência e parâmetro; marcado v5 sem as tabelas é recusado |
| `app/widgets/app_multi_choice_field_test.dart` | marcar/desmarcar, desabilitado, erro, ajuda, semântica, 2× sem estouro |
| `features/measurements/presentation/stations_screen_test.dart` | vazio; cadastrar ETE (pH e Vazão aparecem) e ETA; sem tipo; nome repetido; sem dias; editar frequência e dias; travada; desativar/reativar/excluir; 2× |
| `…/presentation/station_screen_test.dart` | lista com subtítulos; novo produto "Cal" em kg; duplicado; limites invertidos; editar, desativar, excluir; estação não encontrada; 2× |
| `…/presentation/station_labels_test.dart` | cada rótulo |
| `features/deadlines/presentation/module_screen_test.dart` | linha "ETE e ETA" sem estação e com 2; toque abre a lista |
| `features/deadlines/presentation/dashboard_screen_test.dart` | pendência de ETE não aparece (até a 020) |

Conferir que o teste de migração falha com `from4To5` vazio (restaurar o arquivo a partir de cópia).

## Como verificar

```bash
dart format .
```

```bash
flutter analyze
```

```bash
flutter test
```

`dart run drift_dev make-migrations` depois do passo 2: sem diff. `command grep -rE "package:(flutter|drift)" lib/features/measurements/domain`: vazio.

Emulador `Medium_Phone_API_37.0` (dados de teste, preservar). `a(){ ~/Library/Android/sdk/platform-tools/adb -s emulator-5554 "$@"; }`.
1. Antes de instalar: `a exec-out run-as br.com.normatrack.app cat app_flutter/normatrack.sqlite > <scratchpad>/antes-017.sqlite`; no app, Ajustes → Fazer backup, fechar a folha sem enviar, copiar o `.ntbackup` de `cache/backup/` com `run-as`.
2. `flutter build apk --debug` e `a install -r build/app/outputs/flutter-apk/app-debug.apk`. **Nunca** `flutter install`, `pm clear` ou desinstalar. A primeira abertura fica uns segundos com a tela preta.
3. Banco: `user_version` 5, `quick_check` ok, todas as tabelas antigas iguais linha a linha, `station_id` nulo.
4. Restaurar pelo app o backup v4 feito no passo 1 (conferir que migra) antes de criar dados novos.
5. Fluxo: Ambiental → "ETE e ETA" → criar uma ETE quinzenal e uma ETA seg–sex; adicionar "Cal" (kg); editar o pH; mudar os dias; Painel sem linhas de ETE/ETA.
6. Fonte 2,0 nas telas e sheets; voltar a 1,0.

## Suposições ([suposição], registradas em C30 e com `// TODO(RF-AMB-07):` no código)

- Unidades padrão: vazão em m³/dia, cloro em mg/L, turbidez em uNT (editáveis).
- ETA nova com os sete dias marcados; ETE nova semanal.
- Nome de estação único por empresa e tipo.
- Limites e valores de ETE/ETA com até 2 casas decimais.
- Estação desativada para de cobrar, inclusive o passado (como os pontos, C26) — aplicada na 020.

## Riscos e alternativas descartadas

- *Dias da ETA numa coluna da estação:* descartado; mudar os dias reescreveria o passado (o usuário pediu "só daqui para frente").
- *Histórico de dias como JSON numa coluna:* descartado; foge do padrão de tabela filha (D011) e do preparo para sincronização.
- *Frequência por parâmetro:* descartada pelo usuário.
- *Lista livre de produtos por lançamento:* descartada pelo usuário.
- *Coluna de notificação já na v5:* descartada; nasce na 021, com a regra e o teste dela (nova migração).
- *Marcar parâmetro como "produto químico":* não pedido; um parâmetro por produto basta. Se a exportação (018) precisar separar, vira coluna lá.
- Risco: `SegmentedButton` com "Quinzenal" e fonte 2,0 pode apertar; o teste de 2× cobre e, se estourar, o componente passa a quebrar o rótulo.
