# Plano — 016 Resíduos sólidos e perigosos

Ponto de partida para quem for implementar. Leia antes o [README](README.md) (escopo e critérios), o fim do [journal](journal.md) e, no código, a base de medições da task 013 e as telas de ruídos da task 014, que este plano estende.

## Contexto do repositório (2026-11-30)

- Flutter 3.x / Dart 3 (o que estiver no `pubspec.lock`); drift 2.35.0, Riverpod 3, go_router 17. Nenhum pacote novo nesta task.
- Banco na **v3** (`AppDatabase.currentSchemaVersion = 3` em `lib/core/database/app_database.dart`), `stepByStep(from1To2, from2To3)` vindo de `app_database.steps.dart` (gerado). `build.yaml`: `schema_dir: drift_schemas/`, `test_dir: test/core/database/`. `make-migrations` gera `drift_schemas/app/drift_schema_v4.json`, os steps e `test/core/database/app/generated/schema_v4.dart`; **não** sobrescreve `test/core/database/app/migration_test.dart` (o teste com dados é escrito à mão, como o `v2 to v3`).
- Base genérica de medições (task 013, D015) em `lib/features/measurements/`: `MeasurementContext` (`noise`, `effluent`, `water`), `MeasurementFrequency`, `MeasurementPeriod`, `MeasurementParameter` (+ `Input`), `Measurement` (+ `MeasurementEntry`), `measurement_validation.dart`, `pending_launch.dart` (`pendingLaunches`, `PendingGroup`, `groupPendingLaunches`), `MeasurementRepository` e `LocalMeasurementRepository`.
- Ruídos (task 014): `noise_launch_screen.dart`, `noise_points_screen.dart`, `point_sheet.dart`, `skip_reason_sheet.dart`, `monitoring_section.dart`, `measurement_labels.dart`, `measurement_providers.dart`; widgets `MeasurementInputRow`, `PeriodNavigator`, `DecimalInputFormatter`.
- Painel (task 015): `pending_section.dart` com `launchRouteFor(PendingGroup)` e `_iconFor(MeasurementContext)`; `todayProvider` em `lib/core/today.dart`.
- Backup (D014): `_tablesByVersion` em `lib/features/backup/data/local_backup_service.dart` lista as tabelas obrigatórias por versão. A v4 **não cria tabela**, só colunas: não entra chave 4 no mapa.
- Armadilhas conhecidas (journals 013–015): `grep` do shell é ugrep (use `command grep`); zsh não separa variáveis em palavras; ao testar mutações, **nunca** `git checkout` de arquivo com alteração não commitada (copie antes); fonte de teste Ahem estoura linhas com escala grande, então teste com `textScaler` 2.0.

## Decisões de modelo

**Resíduos entram na base genérica** (alternativa descartada: tabelas próprias `waste_types`/`waste_records`, que duplicariam períodos, pendências, "sem medição", Painel e exclusão em cascata). Um **tipo de resíduo** é um `MeasurementParameter` do contexto novo `waste`; o lançamento de um tipo num período é um `Measurement` com `value` = quantidade **gerada** e o campo novo `stored` = quantidade **armazenada**. Vira a decisão **D016** em `docs/decisoes.md`.

### Valores de referência

`MeasurementContext` (ordem de exibição; `code` persistido):

| Valor | code | label | módulo | defaultUnit | frequencies |
|---|---|---|---|---|---|
| `noise` | `noise` | Ruídos | environmental | `dB(A)` | `[weekly]` |
| `waste` (novo) | `waste` | Resíduos | environmental | `kg` | `[weekly, monthly]` |
| `effluent` | `effluent` | Controle da ETE | environmental | `null` | todas (`MeasurementFrequency.values`) |
| `water` | `water` | Controle da ETA | environmental | `null` | todas |

`frequencies` é um getter novo (`List<MeasurementFrequency>`); a task 017 restringe ETE/ETA. `waste` entra **depois de `noise`** no enum (a ordem só afeta exibição/ordenação; o `code` não muda).

`WasteClass` (novo, `lib/features/measurements/domain/waste_class.dart`; ordem de exibição; `code` persistido, D007):

| Valor | code | label | description |
|---|---|---|---|
| `classI` | `class_i` | Classe I | Perigosos |
| `classIIA` | `class_ii_a` | Classe II-A | Não perigosos, não inertes |
| `classIIB` | `class_ii_b` | Classe II-B | Não perigosos, inertes |

Com `static WasteClass fromCode(String)` que lança `ArgumentError` para código desconhecido (como os outros enums).

### Contratos

`MeasurementParameterInput` e `MeasurementParameter` ganham `final WasteClass? wasteClass;` (parâmetro nomeado opcional; entra em `==`, `hashCode`, `toString` e `toInput()`).

`MeasurementEntry` ganha `final double? stored;` e `Measurement` ganha `final double? stored;` (entra em `==`, `hashCode`, `toEntry()`). `isSkipped` continua `value == null`.

`measurement_validation.dart`:

```dart
enum ParameterField { name, frequency, limitMin, limitMax, wasteClass }
enum EntryField { value, stored, note }
// EntryFieldErrorType continua { required, invalid }.

MeasurementParameterInput normalizeParameterInput(MeasurementParameterInput input); // preserva wasteClass
List<ParameterFieldError> validateParameter(
  MeasurementParameterInput input,
  MeasurementContext context,
);
MeasurementEntry normalizeEntry(MeasurementEntry entry); // preserva stored
List<EntryFieldError> validateEntry(
  MeasurementEntry entry,
  MeasurementContext context,
);
```

O `FakeMeasurementRepository` (`test/helpers/`) e o `LocalMeasurementRepository` passam a chamar com o contexto do parâmetro.

### Regras exatas

Validação do parâmetro (além das atuais):
- `waste`: `wasteClass == null` → `wasteClass/required`. Fora de `waste`: `wasteClass != null` → `wasteClass/invalid`.
- `frequency` fora de `context.frequencies` → `frequency/invalid` (vale para todos os contextos; ruídos já só cria semanal).
- `waste` não tem limites: `limitMin` ou `limitMax` não nulos → `limitMin/invalid` / `limitMax/invalid`.
- Nome duplicado continua por empresa + contexto (sem acento/caixa), **independente da classe** (dois "Papelão" na mesma empresa são recusados mesmo em classes diferentes). **[suposição]**
- Trocar a classe é permitido a qualquer momento (não mexe em períodos). Trocar a frequência com medições vivas continua `frequency/locked`.

Validação da entrada (`validateEntry(entry, context)`, depois de `normalizeEntry`):
- Todos: `value` não finito → `value/invalid`; sem `value`, sem `stored` e sem `note` → `note/required` (como hoje).
- `waste`: `value != null` e `stored == null` → `stored/required`; `value == null` e `stored != null` → `value/required`; `value < 0` → `value/invalid`; `stored` não finito ou `< 0` → `stored/invalid`. "Sem medição" = `value` e `stored` nulos com `note`.
- Fora de `waste`: `stored != null` → `stored/invalid`.
- Observação junto de valor continua aceita (a tela não mostra, mas preserva ao salvar).

Pendências: **sem mudança** no algoritmo. Como gerada e armazenada são obrigatórias juntas, qualquer medição viva de um tipo conta como preenchida. O agrupamento por `(empresa, contexto, frequência)` já separa semanal de mensal.

`savePeriod`: grava/compara também `stored` (insert, update e a checagem "não mudou"). Erros de entrada saem em `MeasurementValidationException.entryErrors`, como hoje.

Exclusão da empresa: já exclui parâmetros e medições de todos os contextos (`_deleteMeasurements`); nada a fazer, mas o teste do repositório ganha um caso com `waste`.

### Dados e migração v3 → v4

| Tabela | Coluna nova | Tipo | Nulo | Observação |
|---|---|---|---|---|
| `measurement_parameters` | `waste_class` | TEXT | sim | `WasteClass.code`; só no contexto `waste` |
| `measurements` | `stored_value` | REAL | sim | quantidade armazenada; só no contexto `waste` |

Drift: `TextColumn get wasteClass => text().nullable()();` em `MeasurementParameters` e `RealColumn get storedValue => real().nullable()();` em `Measurements` (o domínio chama de `stored`; o mapper converte). Sem índice novo.

```dart
// Task 016: resíduos (classe do tipo e quantidade armazenada).
from3To4: (m, schema) async {
  await m.addColumn(schema.measurementParameters, schema.measurementParameters.wasteClass);
  await m.addColumn(schema.measurements, schema.measurements.storedValue);
},
```

(`Migrator.addColumn(TableInfo, GeneratedColumn)` conferido em `drift-2.35.0/lib/src/runtime/query_builder/migration.dart:473`; as `Shape` dos steps expõem as colunas como getters.)

Comandos:

```bash
dart run build_runner build --delete-conflicting-outputs
dart run drift_dev make-migrations
```

Backup: nenhuma tabela nova, `_tablesByVersion` fica igual. Testes: backup v3 (com medições de ruído) restaura e migra para v4 com as colunas novas nulas; ida e volta de um backup v4 com um tipo de resíduo e uma medição com `stored`.

## Telas

Toda UI segue `docs/07-design-system.md`. Protótipos em [prototypes/](prototypes/) (aprovar antes de implementar).

### Rotas (`lib/app/router.dart`)

```dart
/// Lançamento de resíduos da [frequency]; [period] abre o período que contém a data.
static String waste(String companyId, {MeasurementFrequency frequency = MeasurementFrequency.weekly, DateTime? period});
// → '/empresas/<id>/modulos/ambiental/residuos?frequencia=semanal&periodo=AAAA-MM-DD'
//   (frequencia: 'semanal' | 'mensal'; periodo omitido quando null)
static String wasteTypes(String companyId); // → '.../ambiental/residuos/tipos'
```

Filhas de `modulos/:modulo` com `parentNavigatorKey: rootKey`, como `ruidos`/`pontos`. Query `frequencia` desconhecida ou ausente → semanal. `periodo` inválido → período atual; futuro → atual (como `semana` em ruídos).

### Componente novo: `MeasurementPairInputRow` (`lib/app/widgets/measurement_pair_input_row.dart`)

Linha de lançamento com **dois** valores, genérica (não sabe de resíduos):

```dart
const MeasurementPairInputRow({
  required String name,
  String? previousLabel,              // "Anterior: 120,0 · 80,0 kg"
  required TextEditingController firstController,
  required TextEditingController secondController,
  required String firstLabel,         // "Gerada"
  required String secondLabel,        // "Armazenada"
  required String unit,               // "kg", no sufixo dos dois campos
  required String firstFieldLabel,    // rótulo acessível: "Gerada de Óleo usado"
  required String secondFieldLabel,
  String? firstError, String? secondError,
  String? skippedReason,
  required String menuLabel,          // "Sem medição neste tipo"
  required VoidCallback onSkip,
  required VoidCallback onUndoSkip,
  ValueChanged<String>? onChanged,
  int decimals = 1,
});
```

Layout: linha de cima com nome (`labelLarge`) e "Anterior" (`bodySmall`, tabular) à esquerda e menu ⋮ à direita (48 de toque); abaixo, os dois campos lado a lado (`Expanded`, `AppSpacing.md` entre eles), cada um com rótulo acima (`labelMedium`), `DecimalInputFormatter(decimals)`, teclado decimal, texto tabular alinhado à direita e a unidade no sufixo com o mesmo padding do `MeasurementInputRow`. Erro de cada campo com `FieldErrorText` abaixo dele. Acima de 1,3× de fonte (`MeasurementInputRow.stackedTextScale`), os campos ficam um embaixo do outro. Sem medição: "Sem medição: motivo" abaixo do nome, campos somem e o ⋮ vira "Desfazer" (como no `MeasurementInputRow`). Sem número em círculo (tipos não são pontos numerados) e sem aviso de limite.

Teste: `test/app/widgets/measurement_pair_input_row_test.dart` (digitar nos dois campos, erros, menu → onSkip, modo sem medição com Desfazer, escala 1,0 lado a lado e 2,0 empilhado sem overflow, semântica dos rótulos).

### Tipos de resíduo (`waste_types_screen.dart` + `waste_type_sheet.dart`)

- Faixa: `BandTitle('Tipos de resíduo', subtitle: empresa)`.
- Uma `SectionCard` por classe **que tenha tipos ativos**, título "Classe I · perigosos", "Classe II-A · não perigosos, não inertes", "Classe II-B · não perigosos, inertes", legenda com a contagem; `NavRow` por tipo com subtítulo da frequência ("Semanal"/"Mensal"). Depois, "Desativados" (todas as classes, subtítulo "Classe II-A · Semanal").
- FAB `FloatingActionButton.extended` "Novo tipo". Vazio: `EmptyState` (`Icons.recycling`, "Nenhum tipo de resíduo", "Cadastre os resíduos que a empresa gera, como óleo usado, papelão ou entulho.", ação "Cadastrar tipo").
- Sheet "Novo tipo"/"Editar tipo": Nome* (hint "Ex.: Óleo usado"); Classe* com `SegmentedButton<WasteClass>` (segmentos "I", "II-A", "II-B", `showSelectedIcon: false`, sem seleção inicial no cadastro) e, abaixo, a descrição da classe escolhida em `bodySmall` (ou "Classe I são os perigosos; II-A e II-B, os não perigosos." sem escolha); Frequência com `SegmentedButton<MeasurementFrequency>` "Semanal" | "Mensal" (padrão semanal). Na edição com lançamentos, a frequência fica desabilitada com ajuda "Não dá para mudar: já há lançamentos." (vem do erro `frequency/locked`; para saber antes, a tela consulta se o tipo tem medição viva nos dados já carregados). Erros: "Informe o nome", "Já existe um tipo com esse nome", "Escolha a classe". Edição: Desativar/Reativar e Excluir (confirmação "Excluir tipo?" / "Os lançamentos dele também serão excluídos."), como a sheet do ponto.
- Ordem dentro da classe: a do repositório (position, nome). Sem reordenar nesta task.

### Lançamento de resíduos (`waste_launch_screen.dart`)

Mesmo comportamento da tela de ruídos (task 014), com estas diferenças:
- Faixa: `BandTitle('Resíduos', subtitle: empresa)`, ação `Icons.tune` "Tipos de resíduo" → `AppRoutes.wasteTypes`. `PeriodNavigator` na frequência da rota (tooltips "Semana anterior"/"Próxima semana" ou "Mês anterior"/"Próximo mês").
- Linhas: tipos **da frequência da tela**: ativos que já cobravam no período, mais qualquer tipo com medição salva nele (mesma regra de `_rows` dos ruídos).
- Corpo: uma `SectionCard` por classe com linhas, título "Classe I · perigosos" etc., legenda "n de m"; um `MeasurementPairInputRow` por tipo (rótulos "Gerada"/"Armazenada", unidade `kg`, "Anterior: 120,0 · 80,0 kg" ou "Anterior: sem medição").
- Abaixo dos cards, `OutlinedButton.icon` "Sem medição nesta semana"/"Sem medição neste mês" (motivo vale para os tipos ainda vazios; um tipo com só um dos dois campos não é "vazio").
- Salvar: valida na tela antes de chamar o repositório — número inválido → "Valor inválido" no campo; só um dos dois → "Informe a quantidade" no vazio. Erros do repositório mapeados por campo (`EntryField.value`/`stored`/`note`). SnackBar "Semana 48 salva" / "Novembro/2026 salvo". Período futuro: "Não dá para lançar um período futuro".
- Vazios: sem tipo nenhum na frequência → `EmptyState` "Nenhum tipo de resíduo" com "Cadastrar tipo" (abre a sheet com a frequência da tela pré-selecionada); com tipos, mas nenhum no período → "Nenhum tipo neste período" / "Os tipos de resíduo foram cadastrados depois deste período.".
- Descartar alterações: igual aos ruídos ("O que foi digitado neste período não foi salvo.").

Reuso: extrair da tela de ruídos para `launch_rows.dart` as funções puras `savedIn(all, period)`, `rowsFor(params, saved, period)` e `previousMeasurement(all, id, period)`, e usar nas duas telas (refatoração sem mudança de comportamento; os testes de ruídos garantem). O resto da tela é escrito para resíduos; generalizar a tela inteira fica para a 017, que terá o terceiro caso.

### Módulo Ambiental (`monitoring_section.dart`)

A seção "Automonitoramento" ganha, abaixo de "Ruídos", as linhas de resíduos (`Icons.recycling`):
- Sem tipos ativos: uma linha "Resíduos", situação neutra "Nenhum tipo cadastrado", toque → `AppRoutes.waste(id)` (semanal, que mostra o vazio com "Cadastrar tipo").
- Tipos ativos numa só frequência: uma linha "Resíduos", subtítulo "3 tipos · semanal" / "1 tipo · mensal".
- Nas duas frequências: "Resíduos semanais" (subtítulo "3 tipos") e "Resíduos mensais" ("2 tipos").
- Situação de cada linha como a de ruídos, com a frequência certa: "n semanas atrasadas"/"n meses atrasados", "A lançar", "Em dia". Toque abre o período pendente mais antigo daquela frequência, ou o atual.
- `monitoringStatus(pending, activeCount)` passa a receber a frequência e o rótulo do vazio: `monitoringStatus(pending, active, {required MeasurementFrequency frequency, required String emptyLabel})`. Ruídos chama com `weekly` e "Nenhum ponto cadastrado".

### Painel (`pending_section.dart`)

- `launchRouteFor`: `waste` → `AppRoutes.waste(companyId, frequency: g.frequency, period: g.oldest.period.start)`.
- `_iconFor`: `waste` → `Icons.recycling`.
- Título continua "Resíduos · Empresa"; o subtítulo do período ("Semana 48 · …" ou "Novembro/2026") já distingue semanal de mensal.

### Providers (`measurement_providers.dart`)

`wasteTypesProvider` (family por empresa, `includeArchived: true`) e `wasteMeasurementsProvider` (family por empresa), como os de ruídos.

### Rótulos (`measurement_labels.dart`)

- `wasteClassTitle(WasteClass c)` → "Classe I · perigosos" (label + " · " + description em minúscula).
- `previousPairLabel(Measurement? m, String unit)` → `null` / "Anterior: sem medição" / "Anterior: 120,0 · 80,0 kg".
- `typesSubtitle(int n, MeasurementFrequency? f)` → "3 tipos · semanal" (com `f`) / "1 tipo" (sem).
- `wasteRowTitle(MeasurementFrequency f, {required bool split})` → "Resíduos" / "Resíduos semanais" / "Resíduos mensais".
- `periodSavedLabel(MeasurementPeriod p)` → "Semana 48 salva" / "Novembro/2026 salvo" (o snackbar de ruídos passa a usar).

## Ordem de implementação e commits

Direto na `main`, um commit por passo com `dart format .`, `flutter analyze` e `flutter test` verdes, e `git push origin main` em seguida. Mensagens com `[task 016, RF-AMB-03, RF-AMB-04]`. Atualizar o journal a cada passo.

1. `feat(medicoes): resíduos na base de medições e migração v3 → v4` — `WasteClass`, contexto `waste` e `frequencies`, campos novos, validação, mapper, repositório, fake, tabelas, `make-migrations`, `from3To4`, testes de domínio/repositório/migração/backup.
2. `feat(widgets): MeasurementPairInputRow` — widget + teste + `docs/07-design-system.md` (componente).
3. `feat(residuos): tipos de resíduo` — rotas, providers, tela, sheet, testes de widget.
4. `feat(residuos): lançamento, módulo e painel` — `launch_rows.dart` (e refator de ruídos), tela de lançamento, `MonitoringSection`, `pending_section`, testes.
5. Verificação no emulador (ver abaixo); correções viram commits `fix(residuos): …`.
6. `docs(residuos): fechamento da task 016` — README (critérios), journal, índice, `docs/03-dominio.md`, `docs/decisoes.md` (D016), `docs/05-roadmap.md`, `docs/06-perguntas-em-aberto.md` (C29), `docs/07-design-system.md` (telas), wireframes aprovados copiados para `docs/design/wireframes/`.

## Testes por arquivo

- `test/features/measurements/domain/waste_class_test.dart`: códigos estáveis (`class_i`, `class_ii_a`, `class_ii_b`), ordem, `fromCode` desconhecido lança.
- `measurement_context_test.dart` (existente): `waste` com code, label, kg e `frequencies`; códigos antigos inalterados.
- `measurement_validation_test.dart`: tipo sem classe → `wasteClass/required`; classe em ruído → `wasteClass/invalid`; `waste` diário → `frequency/invalid`; `waste` com limite → `invalid`; entrada `waste` só gerada → `stored/required`; só armazenada → `value/required`; negativos → `invalid`; `0` e `0` válido; sem medição válida; `stored` em ruído → `stored/invalid`; normalização preserva `stored` e `wasteClass`.
- `pending_launch_test.dart`: tipos semanal e mensal na mesma empresa geram pendências separadas e `groupPendingLaunches` dá dois grupos.
- `local_measurement_repository_test.dart`: criar tipo com classe e ler de volta; editar classe; duplicado entre classes recusado; salvar gerada+armazenada e ler; editar só `stored` grava e muda `updatedAt`; salvar igual não muda `updatedAt`; entrada incompleta não grava nada; excluir empresa exclui tipos e medições de resíduo.
- `test/core/database/app/migration_test.dart`: `v3 to v4` com dados (um parâmetro de ruído e uma medição): linhas iguais e colunas novas nulas (`testWithDataIntegrity`, como `v2 to v3`).
- `test/core/database/schema_test.dart`: colunas novas presentes.
- `test/features/backup/…`: backup v3 restaura e migra para v4; ida e volta v4 com resíduo.
- `test/app/widgets/measurement_pair_input_row_test.dart`: ver acima.
- `test/features/measurements/presentation/waste_types_screen_test.dart`: vazio e "Cadastrar tipo"; cadastrar (nome, classe, frequência) e aparece na seção da classe; sem classe mostra "Escolha a classe"; duplicado; editar classe muda de seção; frequência travada com lançamento; desativar/reativar; excluir com confirmação.
- `waste_launch_screen_test.dart`: seções por classe com legenda; digitar os dois e salvar (snackbar "Semana 48 salva"); só um campo → "Informe a quantidade" e nada salvo; sem medição por tipo e no período; anterior "120,0 · 80,0 kg"; rota mensal mostra "Novembro/2026" e só tipos mensais; próximo desabilitado no período atual; descartar alterações; vazio com "Cadastrar tipo"; fonte 2,0 sem overflow.
- `module_screen_test.dart`: linha "Resíduos" sem tipos; uma frequência; duas linhas com duas frequências; situação atrasada mensal ("2 meses atrasados"); toque abre o período certo.
- `dashboard` / `pending_section` test: pendência de resíduos com ícone e "Lançar" para `…/residuos?frequencia=mensal&periodo=2026-10-01`.
- `noise_*_test.dart` e `measurement_labels` (existentes) seguem verdes depois do refator.

Dados de exemplo nos testes: empresa "Indústria Alfa Ltda", hoje = 2026-11-26 (quinta, semana 48: 23 a 29/11/2026; mês corrente novembro); tipos "Óleo usado" (Classe I, semanal), "Papelão" (II-A, semanal), "Entulho" (II-B, mensal); medição anterior de "Óleo usado" na semana 47 (16/11) gerada 120,0 e armazenada 80,0.

## Como verificar

```bash
dart format .
flutter analyze
flutter test
dart run drift_dev make-migrations   # depois do commit 1: sem diff
```

Emulador `Medium_Phone_API_37.0` (dados de teste, preservar): antes de instalar a v4, copiar o banco para o scratchpad (`adb exec-out run-as br.com.normatrack.app cat app_flutter/normatrack.sqlite > <scratchpad>/antes-016.sqlite`) e fazer backup pelo app (Ajustes → Fazer backup). Instalar com `flutter build apk --debug` + `adb install -r build/app/outputs/flutter-apk/app-debug.apk` (nunca `flutter install`, `pm clear` ou desinstalar). Conferir: tabelas antigas iguais linha a linha ao banco copiado e colunas novas nulas; cadastrar tipos nas três classes (um mensal); lançar uma semana com gerada/armazenada; sem medição; módulo com duas linhas; Painel com a pendência mensal; fonte 2,0 (voltar a 1,0 no fim).

## Suposições ([suposição], também em C29 de `docs/06-perguntas-em-aberto.md` e `// TODO(RF-AMB-03):` no código)

- Significado de "armazenada" a confirmar com a cliente antes do relatório (task 018); o app só guarda o número digitado. (decisão do usuário)
- Nome do tipo único por empresa, mesmo em classes diferentes.
- Uma casa decimal em kg ("12,5"), como em ruídos.
- Sem limites para resíduos.
- Tipo arquivado para de cobrar (inclusive o passado), como os pontos (C26).

## Riscos e alternativas descartadas

- **Tabelas próprias de resíduos**: descartado (ver "Decisões de modelo").
- **Dois parâmetros por tipo (um para gerada, outro para armazenada)**: descartado; quebraria "um tipo = uma linha" e permitiria lançar metade.
- **Generalizar a tela de lançamento agora**: adiado para a 017 (terceiro caso); nesta task só as funções puras são compartilhadas.
- Renomear `Measurement.value` para algo como `generated` em resíduos: descartado; o domínio é genérico e o rótulo fica na UI.
- Risco: `addColumn` em tabela com índice parcial — o SQLite aceita `ALTER TABLE ADD COLUMN` sem recriar índices; o teste de migração com dados cobre.
