# Plano técnico — 025

> **Plano autocontido.** Um agente sem o histórico da conversa deve conseguir implementar a task só com esta pasta, o `CLAUDE.md` e o código. Suposições de negócio estão marcadas com **[suposição]** e viram `// TODO(RF-XXX):` no código. Ver o checklist em `.claude/skills/task/SKILL.md` (passo 3). As decisões de tela estão no [journal](journal.md) (entradas de refinamento de 2026-12-03).

## Abordagem

O prazo deixa de ter módulo: sai o campo `module` do domínio e a coluna `deadlines.module` do banco (migração v7 → v8). A lista de prazos que hoje fica dentro de cada módulo vira a tela **Prazos da empresa** (`/empresas/:id/prazos`), aberta por um card "Prazos" no topo da tela da empresa. A tela de módulo passa a mostrar só os lançamentos: o Ambiental com Automonitoramento e ETE/ETA, Produtos Controlados com Estoque e o Controle de Qualidade com o aviso "Produtos e lotes em breve". O Painel e as notificações deixam de depender de módulo habilitado.

## Contexto do repositório (em 2026-12-03)

- Flutter 3.47.9, drift 2.35.0 (`drift_dev` 2.35.0), go_router, Riverpod. Nenhuma dependência nova.
- Schema atual: `AppDatabase.currentSchemaVersion = 7` (`lib/core/database/app_database.dart`), migrações em `stepByStep` com o helper gerado `app_database.steps.dart`. Os snapshots ficam em `drift_schemas/app/drift_schema_vN.json` e os schemas de teste em `test/core/database/app/generated/` (configurado em `build.yaml`). Para gerar a v8: `dart run build_runner build --delete-conflicting-outputs` e depois `dart run drift_dev make-migrations`, que cria `drift_schema_v8.json`, `schema_v8.dart`, atualiza `app_database.steps.dart` (`from7To8`) e `test/core/database/app/migration_test.dart` (o grupo "simple database migrations" passa a cobrir a v8 sozinho).
- `Deadline`/`DeadlineInput` (`lib/features/deadlines/domain/deadline.dart`) têm `module` obrigatório. Também usam o campo: `deadline_validation.dart` (`normalizeDeadlineInput`), `data/deadline_mapper.dart`, `data/local_deadline_repository.dart` (filtro opcional em `watchByCompany`, `innerJoin` com `company_modules` em `watchUpcoming`, `_checkModuleEnabled` em `create`/`update`, cópia em `renew`) e `deadline_repository.dart` (`ModuleNotEnabledException`, docs dos métodos).
- Telas: `presentation/module_screen.dart` (`ModuleScreen` → `_Deadlines`: segmentado, FAB, seções por categoria, mais `MonitoringSection` no Ambiental e o card "Estoque" em Produtos Controlados), `deadline_form_screen.dart` (recebe `slug`; `_Missing.module`; usa `moduleFromSlug`), `deadline_detail_screen.dart` (recebe `slug`; confere `d.module != module`; faixa `'${company.displayName} · ${module.label}'`), `deadline_providers.dart` (`moduleDeadlinesProvider`, `moduleClosedDeadlinesProvider`, `companyDeadlinesProvider`), `dashboard_screen.dart` (linha 212) e `deadline_labels.dart` (`modulePending`).
- `lib/features/companies/presentation/company_detail_screen.dart`: seção "Módulos" com `modulePending` por módulo; `companyDeadlinesProvider` já lista todos os prazos em aberto da empresa. `module_gate.dart`: `ModuleGate` carrega a empresa e confere o módulo.
- Rotas em `lib/app/router.dart`: `AppRoutes.newDeadline/deadline/editDeadline(companyId, module, …)` e as `GoRoute` `prazos/novo` e `prazos/:prazo` (+ `editar`) dentro de `modulos/:modulo`. `lib/app/notification_navigation.dart` usa `AppRoutes.deadline(…, deadline.module, …)`. A notificação guarda só o id do prazo, então nenhuma URL antiga precisa continuar funcionando.
- `SituationCounts.of(deadlines, today)` (`domain/deadline_summary.dart`) já conta vencidos, a vencer e vigentes.
- Widgets existentes que bastam: `SectionCard`, `NavRow` (`leadingIcon`, `title`, `subtitle`, `trailing`), `StatusText(label, tone)`, `EmptyState(icon, title, message, actionLabel?, onAction?, inline)`, `BandTitle`, `BandSegmentedButton`, `DeadlineCard`. `StatusTone`: `overdue | dueSoon | ok | closed`. Nenhum componente novo.
- Backup (`lib/features/backup/data/local_backup_service.dart`): restaurar um arquivo de versão anterior abre o banco e roda as migrações; não precisa de código novo, só de teste.
- Armadilha: `test/helpers/fake_deadline_repository.dart` reimplementa as regras (inclusive `ModuleNotEnabledException` e o filtro de `watchUpcoming` por módulo) e precisa mudar junto com o repositório.

## Ordem de implementação

Commits direto na `main`, cada um com `dart format .`, `flutter analyze` e `flutter test` verdes, seguido de `git push origin main`. Formato: `tipo(escopo): descrição [task 025, RF-…]`.

1. **`refactor(empresas): CompanyGate e resumo de prazos da empresa [task 025, RF-PRZ-05]`**: só adições, nada muda na tela.
   - Criar `CompanyGate` (abaixo) e fazer `ModuleGate` usá-lo.
   - Criar `companyDeadlineSummary` em `deadline_labels.dart`, com teste. `modulePending` continua por enquanto.
2. **`feat(prazos): prazos da empresa, fora dos módulos [task 025, RF-PRZ-01, RF-EMP-03]`**: a troca inteira, num commit só. Remover o campo quebra a compilação de todas as telas que o usam, então domínio, dados, migração e telas não se separam sem deixar a suíte vermelha.
   - Domínio e dados sem `module`; migração v7 → v8 gerada e testada.
   - Rotas novas; tela "Prazos da empresa"; card na tela da empresa.
   - Formulário, detalhe, Painel e notificação nas rotas novas.
   - `ModuleScreen` sem prazos e movida para `companies/presentation`; aviso do Controle de Qualidade.
   - Fake e testes atualizados.
3. **`docs(prazos): prazos da empresa no domínio e no design system [task 025, RF-PRZ-01]`**:
   - `docs/03-dominio.md`, `docs/07-design-system.md` e os wireframes.
   - `docs/decisoes.md` (D020) e `docs/06-perguntas-em-aberto.md` (C20).
   - Fechamento da task: journal, README, índice e roadmap.

Conferir no Android (passo 2) antes do passo 3, com dados de teste do emulador.

## Arquivos

| Camada | Arquivo | Mudança |
|---|---|---|
| core | `lib/core/database/app_database.dart` | `currentSchemaVersion = 8`; `from7To8` |
| core | `lib/core/database/app_database.steps.dart`, `drift_schemas/app/drift_schema_v8.json` | gerados |
| domain | `lib/features/deadlines/domain/deadline.dart` | sem `module` em `Deadline` e `DeadlineInput` (campo, construtor, `==`, `hashCode`, `toString`, `toInput`); remover import de `module_type.dart` e o `TODO(RF-PRZ-01): categorias permitidas por módulo (C20)` |
| domain | `lib/features/deadlines/domain/deadline_validation.dart` | `normalizeDeadlineInput` sem `module` |
| domain | `lib/features/deadlines/domain/deadline_repository.dart` | `watchByCompany` sem o parâmetro `module`; remover `ModuleNotEnabledException`; docs de `watchUpcoming`, `create` e `update` |
| data | `lib/features/deadlines/data/deadline_tables.dart` | remover `TextColumn get module` |
| data | `lib/features/deadlines/data/deadline_mapper.dart` | sem `module` (e sem import de `module_type.dart`) |
| data | `lib/features/deadlines/data/local_deadline_repository.dart` | sem filtro, sem join com `company_modules`, sem `_checkModuleEnabled`, sem `module` em `renew`; remover `_modules` e o `TODO(RF-EMP-02)` |
| presentation | `lib/features/companies/presentation/company_gate.dart` | **novo** `CompanyGate` |
| presentation | `lib/features/companies/presentation/module_gate.dart` | usa `CompanyGate`; texto do "Módulo desligado" |
| presentation | `lib/features/companies/presentation/module_screen.dart` | **movido** de `deadlines/presentation/module_screen.dart` e reescrito sem prazos |
| presentation | `lib/features/companies/presentation/company_detail_screen.dart` | card "Prazos" no topo; linhas de módulo sem situação de prazo |
| presentation | `lib/features/deadlines/presentation/company_deadlines_screen.dart` | **novo** `CompanyDeadlinesScreen` (a antiga `_Deadlines`, sem módulo) |
| presentation | `lib/features/deadlines/presentation/deadline_providers.dart` | `moduleDeadlinesProvider` → removido (usar `companyDeadlinesProvider`); `moduleClosedDeadlinesProvider` → `companyClosedDeadlinesProvider` (family por `String companyId`); doc de `upcomingDeadlinesProvider` |
| presentation | `lib/features/deadlines/presentation/deadline_form_screen.dart` | sem `slug`/módulo |
| presentation | `lib/features/deadlines/presentation/deadline_detail_screen.dart` | sem `slug`/módulo; faixa só com a empresa |
| presentation | `lib/features/deadlines/presentation/deadline_labels.dart` | `companyDeadlineSummary`; remover `modulePending` (passo 2) |
| presentation | `lib/features/deadlines/presentation/dashboard_screen.dart` | rota nova |
| app | `lib/app/router.dart` | rotas novas; `ModuleScreen` importado de `companies/presentation` |
| app | `lib/app/notification_navigation.dart` | rota nova |
| test | ver [Testes](#testes) | |

## Valores de referência

| Texto / valor | Onde |
|---|---|
| "Prazos" | título do `SectionCard` na tela da empresa e `BandTitle.title` da tela de prazos |
| "Nenhum prazo em aberto" / "1 prazo em aberto" / "n prazos em aberto" | `NavRow.title` do card |
| `Icons.event_outlined` | ícone do card "Prazos" (`NavRow.leadingIcon`) |
| "Produtos e lotes em breve" | título do aviso do Controle de Qualidade |
| "O cadastro de produtos, compras de matéria-prima, lotes e estoque chega numa próxima versão." | texto do aviso do Controle de Qualidade |
| "Ligue o módulo no cadastro da empresa para usá-lo." | novo texto de "Módulo desligado" (o atual fala em "ver os prazos") |
| `/empresas/:id/prazos`, `…/prazos/novo`, `…/prazos/:prazo`, `…/prazos/:prazo/editar` | rotas novas |

Os textos das telas de prazo que não estão nesta tabela (empty states, snackbars, segmentado, FAB) ficam como estão hoje.

## Domínio e contratos

```dart
// deadline.dart
class DeadlineInput {
  const DeadlineInput({
    required this.category,
    this.authority,
    required this.title,
    required this.dueDate,
    this.reminderDays,
  });
  // == / hashCode / toString sem module:
  // 'DeadlineInput(${category.code}, $title, $dueDate, $reminderDays)'
}

class Deadline {
  Deadline({
    required this.id,
    required this.companyId,
    required this.category,
    this.authority,
    required this.title,
    required this.dueDate,
    required List<int> reminderDays,
    this.status = DeadlineStatus.active,
    this.completedOn,
    this.previousDeadlineId,
    required this.createdAt,
    required this.updatedAt,
  });
}

// deadline_repository.dart
abstract interface class DeadlineRepository {
  /// Não excluídos da empresa, com [statuses] (padrão: só em aberto).
  /// Ordem: vencimento, título (sem acento/caixa), id.
  Stream<List<Deadline>> watchByCompany(
    String companyId, {
    Set<DeadlineStatus> statuses = const {DeadlineStatus.active},
  });

  /// Próximos vencimentos de todas as empresas (RF-PRZ-05): em aberto, não
  /// excluídos, de empresas não excluídas e não arquivadas.
  Stream<List<Deadline>> watchUpcoming();

  /// Lança [DeadlineValidationException] ou [CompanyNotFoundException].
  Future<Deadline> create(String companyId, DeadlineInput input);

  /// Qualquer status; não muda o status. Lança [DeadlineValidationException]
  /// ou [DeadlineNotFoundException].
  Future<Deadline> update(String id, DeadlineInput input);
  // demais métodos sem mudança
}
// ModuleNotEnabledException: removida.
```

```dart
// deadline_labels.dart (passo 1)
/// Resumo dos prazos em aberto da empresa para o card "Prazos": vencidos e
/// a vencer, nessa ordem, separados por " · ". Tom da pior situação.
/// `null` se não há vencidos nem a vencer.
({String label, StatusTone tone})? companyDeadlineSummary(SituationCounts c);

// Exemplos (conferidos à mão):
//  overdue 1, dueSoon 2 → ('1 vencido · 2 a vencer', StatusTone.overdue)
//  overdue 3, dueSoon 0 → ('3 vencidos', StatusTone.overdue)
//  overdue 0, dueSoon 1 → ('1 a vencer', StatusTone.dueSoon)
//  overdue 0, dueSoon 0, current 4 → null
// Plural de "vencido" com o _plural existente; "a vencer" não flexiona.

/// Título do card: 'Nenhum prazo em aberto', '1 prazo em aberto',
/// 'n prazos em aberto' (n = overdue + dueSoon + current).
String companyDeadlineCountLabel(SituationCounts c);
```

```dart
// company_gate.dart (passo 1)
/// Carrega a empresa da rota: "Empresa não encontrada" (inexistente ou
/// excluída) ou carregando; senão monta [builder].
class CompanyGate extends ConsumerWidget {
  const CompanyGate({super.key, required this.companyId, required this.builder});
  final String companyId;
  final Widget Function(BuildContext context, Company company) builder;
}
```

`CompanyGate` usa exatamente os ramos "Empresa não encontrada" (ícone `Icons.apartment_outlined`, "Ela pode ter sido excluída.", "Voltar" → `AppRoutes.companies`) e carregando (`Scaffold(appBar: AppBar(), body: Center(child: CircularProgressIndicator()))`) do `ModuleGate` de hoje. O `ModuleGate` continua conferindo o slug **antes** de carregar a empresa e depois delega ao `CompanyGate`, mantendo o ramo "Módulo desligado". O `_message` privado vira uma função de biblioteca em `company_gate.dart` (`gateMessage(...)`) para os dois usarem.

## Regras de implementação

- **Categoria e órgão:** qualquer categoria e qualquer órgão (ou nenhum), sem relação com módulo. Concluir continua só para laudo e manutenção.
- **Criar prazo:** exige só empresa viva. Empresa arquivada continua aceitando prazo, como hoje (nenhuma checagem de arquivamento existe em `create`). Empresa sem nenhum módulo pode ter prazos.
- **Renovar:** o novo ciclo copia categoria, órgão, título e lembretes, como hoje, sem `module`.
- **Painel (`watchUpcoming`):** `deadlines` `innerJoin` `companies`, com `deadlines.deleted_at IS NULL AND deadlines.status = 'active' AND companies.deleted_at IS NULL AND companies.archived_at IS NULL`. Desligar um módulo não esconde mais nenhum prazo; o `_watch` continua observando `company_modules` (inofensivo) ou pode deixar de observar. Remover `company_modules` das tabelas observadas de `watchUpcoming`.
- **Notificações:** `planDeadlineNotifications` recebe a lista de `watchUpcoming`, então segue a regra nova sem mudança no planner.
- **Detalhe do prazo:** prazo inexistente, excluído ou de **outra empresa** (`d.companyId != company.id`) → "Prazo não encontrado", com "Voltar" para `AppRoutes.deadlines(companyId)`. Depois de excluir o prazo, vai para `AppRoutes.deadlines(company.id)`. Depois de renovar, `AppRoutes.deadline(company.id, next.id)`. Editar → `AppRoutes.editDeadline(company.id, d.id)`.
- **Formulário:** `_Missing` fica `{ company, deadline }`. Salvar: `pop` se possível, senão `go(AppRoutes.deadlines(companyId))`. "Prazo não encontrado" no save volta para `AppRoutes.deadlines(companyId)`. Remover o `catch` de `ModuleNotEnabledException`.
- **Migração v7 → v8:** `await m.dropColumn(schema.deadlines, 'module');`. `ALTER TABLE … DROP COLUMN` exige SQLite ≥ 3.35. O app usa o SQLite embutido (`sqlite3_flutter_libs`, via `drift_flutter`) e nenhum índice, FK ou trigger cita a coluna. Se o teste de migração falhar no `dropColumn`, a alternativa é `await m.alterTable(TableMigration(schema.deadlines));`, que recria a tabela e preserva as linhas; registrar no journal.

## Dados

- `deadlines`: sai `module TEXT NOT NULL`. Nada mais muda (índices `deadlines_company_due`, `deadlines_status_due`, `deadlines_previous_live` e FKs ficam).
- Versão 8, `from7To8` com o comentário `// Task 025: prazo sem módulo.`
- Os valores gravados em `module` são descartados. Não há como recuperá-los depois da migração, e isso é intencional (decisão do usuário, ver journal).

## Interface

Seguir `docs/07-design-system.md`; nenhum componente novo.

**Tela da empresa (`company_detail_screen.dart`).** Ordem do `ListView`: card "Prazos", "Módulos", órgãos, dados, "Gerar relatório", arquivar.

```dart
SectionCard(
  title: 'Prazos',
  children: [
    NavRow(
      leadingIcon: Icons.event_outlined,
      title: companyDeadlineCountLabel(counts),
      trailing: summary == null
          ? null
          : StatusText(label: summary.label, tone: summary.tone),
      onTap: () => context.go(AppRoutes.deadlines(company.id)),
    ),
  ],
)
```

`counts = SituationCounts.of(deadlines, today)`, com `deadlines` do `companyDeadlinesProvider` como hoje. Na verificação do passo 2, o resumo misto excedeu a largura do NavRow no teste de 390 px. O usuário aprovou limitar a largura do StatusText ao espaço disponível, mantendo-o à direita e permitindo quebra de linha. O card aparece sempre, mesmo sem módulos e com a empresa arquivada. As linhas de módulo perdem o `trailing` (não há mais situação de prazo por módulo); remover `modulePending` e o parâmetro `deadlines` de `_modules`/`_moduleRow`.

**Prazos da empresa (`company_deadlines_screen.dart`).** `CompanyDeadlinesScreen({required String companyId})` → `CompanyGate` → `_Deadlines(company)`. É a `_Deadlines` de hoje com estas mudanças:
- `BandTitle(title: 'Prazos', subtitle: company.displayName)`.
- Providers `companyDeadlinesProvider(company.id)` e `companyClosedDeadlinesProvider(company.id)`.
- Sem `_hasMonitoring`, `_hasProducts`, `MonitoringSection` nem card "Estoque". O vazio de "Em aberto" usa `Icons.event_outlined` (era `module.icon`).
- Rotas `AppRoutes.newDeadline(company.id)` e `AppRoutes.deadline(company.id, d.id)`.
- Ficam como estão: segmentado "Em aberto | Encerrados", FAB "Novo prazo" só em "Em aberto", seções por categoria (`categoryPluralLabel`), Encerrados em lista plana do mais recente para o mais antigo e os estados de vazio e erro.

**Módulo (`companies/presentation/module_screen.dart`).** `ModuleScreen({companyId, slug})` → `ModuleGate` → `Scaffold` com `AppBar(title: BandTitle(title: module.label, subtitle: company.displayName))`, sem segmentado e sem FAB. Corpo por módulo:
- `environmental`: `ListView(padding: AppSpacing.screen.copyWith(top: AppSpacing.lg, bottom: AppSpacing.xl), children: [MonitoringSection(companyId: company.id, today: today)])`.
- `controlledProducts`: o mesmo `ListView` com o `SectionCard('Estoque')` de hoje (`NavRow` "Produtos cadastrados", `Icons.inventory_2_outlined`, abre `AppRoutes.products`).
- `qualityControl`: `EmptyState(icon: module.icon, title: 'Produtos e lotes em breve', message: 'O cadastro de produtos, compras de matéria-prima, lotes e estoque chega numa próxima versão.')`, sem ação, não `inline`. Código: `// TODO(RF-QUA-01): telas do Controle de Qualidade (Fase 4).`

Atualizar o doc da classe: "Tela de um módulo da empresa: lançamentos do módulo. Os prazos ficam em `CompanyDeadlinesScreen`."

**Rotas (`router.dart`).**

```dart
static String deadlines(String companyId) => '${company(companyId)}/prazos';
static String newDeadline(String companyId) => '${deadlines(companyId)}/novo';
static String deadline(String companyId, String id) =>
    '${deadlines(companyId)}/$id';
static String editDeadline(String companyId, String id) =>
    '${deadline(companyId, id)}/editar';
```

Dentro de `:id`, ao lado de `editar`, `relatorio` e `modulos/:modulo`: `GoRoute(path: 'prazos', parentNavigatorKey: rootKey, builder: CompanyDeadlinesScreen, routes: [GoRoute('novo'), GoRoute(':prazo', routes: [GoRoute('editar')])])`, com `novo` antes de `:prazo` (comentário igual ao de hoje). Remover `prazos/novo` e `prazos/:prazo` de dentro de `modulos/:modulo`. `DeadlineFormScreen({companyId, deadlineId?})` e `DeadlineDetailScreen({companyId, deadlineId})` perdem `slug`.

**Detalhe:** `BandTitle(title: d.title, subtitle: company.displayName)`, faixa só com o nome da empresa.

## Testes

| Arquivo | Cobre |
|---|---|
| `test/core/database/app/migration_test.dart` | gerado para a v8 + teste manual `migration from v7 to v8 keeps deadlines` com `verifier.testWithDataIntegrity(oldVersion: 7, newVersion: 8, …)`. Na v7, inserir uma empresa, um prazo `renewed` (`module: 'environmental'`, `category: 'license'`, `authority: 'semace'`), o ciclo seguinte `active` apontando para ele (`module: 'quality_control'`), e um lembrete. Na v8, conferir os dois prazos com todos os campos, o `previous_deadline_id`, o lembrete e que `PRAGMA table_info(deadlines)` não tem `module` |
| `test/core/database/schema_test.dart` | sem mudança (deve continuar verde) |
| `test/features/backup/data/local_backup_service_test.dart` | novo `backup v7 com prazo é migrado para a versão atual`, no padrão do teste v4: `verifier.schemaAt(7)`, `INSERT` em `companies` e em `deadlines` com `module`, `PRAGMA user_version = 7`, `VACUUM INTO`, `inspect` → `schemaVersion` 7, `restore`, `validateDatabaseSchema` e o prazo lido pelo `LocalDeadlineRepository` |
| `test/features/deadlines/data/local_deadline_repository_test.dart` | remover `module:` dos inputs e os testes de `ModuleNotEnabledException`. Novo: `watchUpcoming` inclui prazo de empresa **sem nenhum módulo** e de módulo desligado; continua sem empresa arquivada nem excluída. Novo: `watchByCompany` devolve prazos de todas as categorias sem filtro. `renew` copia categoria e órgão |
| `test/features/deadlines/domain/*_test.dart` | remover `module:`; `==` e `toInput` sem módulo |
| `test/features/deadlines/presentation/deadline_labels_test.dart` | `companyDeadlineSummary` (os quatro exemplos acima) e `companyDeadlineCountLabel` (0, 1, 3); remover os de `modulePending` no passo 2 |
| `test/features/companies/presentation/company_gate_test.dart` | **novo**: empresa carregada monta o builder; inexistente mostra "Empresa não encontrada" e "Voltar" vai para Empresas |
| `test/features/deadlines/presentation/company_deadlines_screen_test.dart` | **novo**, com os testes de prazos tirados de `module_screen_test.dart` (seções por categoria, vazio com "Cadastrar prazo", FAB → `/empresas/:id/prazos/novo`, card → detalhe, Encerrados, Encerrados vazio, empresa inexistente). Novo: prazos de categorias diferentes da mesma empresa aparecem juntos, mesmo sem módulo habilitado |
| `test/features/companies/presentation/module_screen_test.dart` | **movido** de `test/features/deadlines/presentation/`; fica com os testes de Automonitoramento, estações, resíduos e Estoque, sem as partes de prazos (ex.: "vazio de prazos"). Novos: nenhum módulo mostra `DeadlineCard`, "Novo prazo" nem o segmentado; Controle de Qualidade mostra "Produtos e lotes em breve"; módulo desligado com o texto novo |
| `test/features/companies/presentation/company_detail_screen_test.dart` | card "Prazos": "Nenhum prazo em aberto" sem prazos; "3 prazos em aberto" + "1 vencido · 1 a vencer" com um de cada; aparece sem módulos; toque vai para `/empresas/:id/prazos`. Linhas de módulo sem situação de prazo |
| `test/features/deadlines/presentation/deadline_form_screen_test.dart`, `deadline_detail_screen_test.dart` | rotas novas, sem `slug`; faixa do detalhe só com o nome da empresa; prazo de outra empresa → "Prazo não encontrado" |
| `test/features/deadlines/presentation/dashboard_screen_test.dart` | o teste que esperava esconder prazo de módulo desligado passa a esperar que ele **apareça**; toque abre `/empresas/:id/prazos/:prazo` |
| `test/app/notification_navigation_test.dart`, `test/app/notification_sync_test.dart`, `test/core/notifications/deadline_notification_planner_test.dart` | rota nova; sem `module:`; prazo de módulo desligado agora gera notificação |
| `test/helpers/fake_deadline_repository.dart` | sem `module`, sem `ModuleNotEnabledException`, `watchUpcoming` filtrando só empresa arquivada |
| demais (`local_company_repository_test`, `local_measurement_repository_test`, `local_treatment_station_repository_test`, `restore_integration_test`, `fake_measurement_repository`) | só remover `module:` dos `DeadlineInput` |

Para achar todos: `grep -rn "module: \|ModuleNotEnabled\|moduleDeadlines\|moduleClosedDeadlines\|modulePending\|slug:" test lib`.

## Como verificar (definição de pronto)

- `dart run build_runner build --delete-conflicting-outputs` e `dart run drift_dev make-migrations` sem diferenças pendentes; `git status` mostra `drift_schema_v8.json` e `schema_v8.dart` versionados.
- `dart format .`, `flutter analyze` e `flutter test` sem erros.
- `grep -rn "\.module\b" lib/features/deadlines` sem resultados; `rg -n -w "ModuleNotEnabledException" lib test` sem resultados.
- Em 2026-12-03, o emulador tinha a versão 1.0.3 (schema 5). O usuário autorizou instalar a 1.0.7 por cima, abrir o app e gerar o backup em schema 7 antes da atualização para v8.
- No emulador, instalando por cima da versão atual (dados de teste existentes, schema 7):
  - Os prazos continuam lá, agora no card "Prazos" da empresa.
  - O Painel mostra os mesmos vencimentos, mais os de módulos desligados, se houver.
  - Tocar num prazo do Painel abre o detalhe com a faixa só com a empresa.
  - Criar, editar, renovar, concluir, cancelar, reabrir e excluir funcionam pela tela nova.
  - Os módulos não mostram prazos, e o Controle de Qualidade mostra o aviso.
  - Restaurar um backup feito antes da atualização funciona.

## Riscos e alternativas

- **Perda do módulo gravado:** os prazos existentes perdem o módulo. Ninguém usa esse dado depois da mudança; a categoria e o órgão continuam.
- **`DROP COLUMN`:** depende de SQLite ≥ 3.35 (ver regras); a alternativa com `alterTable` está descrita.
- **Commit grande no passo 2:** é inevitável para não deixar a suíte vermelha. Revisar com `git diff --stat` antes de commitar.
- **[suposição]** Empresa arquivada continua mostrando o card "Prazos" e aceitando prazos novos, como hoje acontece pelo módulo. Já é o comportamento atual; não precisa de TODO novo.
- *Descartado:* manter `module` opcional para uma ligação futura (decisão do usuário: o campo sai).
- *Descartado:* entrada "Prazos" como `NavRow` dentro de "Módulos"; agrupar por órgão; filtro por órgão; faixa "Empresa · Órgão"; esconder o Controle de Qualidade até a Fase 4 (ver journal).

## Docs a atualizar (passo 3)

- `docs/03-dominio.md`:
  - Tirar `string module "ModuleType"` da entidade `Deadline` no diagrama.
  - Na regra "Próximos vencimentos", tirar "com o módulo habilitado (C20)".
  - Na regra de renovação, manter a C20.
  - Acrescentar que o prazo pertence à empresa e é classificado por categoria e órgão (D020).
- `docs/07-design-system.md`:
  - Linha **Empresa** do inventário: card "Prazos" no topo, com o resumo.
  - Nova linha **Prazos da empresa** (RF-PRZ-01/02): o conteúdo de prazos da linha Módulo de hoje.
  - Linha **Módulo**: só os lançamentos, tirando prazos, segmentado e FAB, e incluindo o aviso do Controle de Qualidade.
  - Linha **Detalhe do prazo**: faixa só com a empresa.
- Wireframes:
  - `EmpresaDetalhe.dc.html`: card "Prazos".
  - `ModuloAmbiental.dc.html`: sem prazos.
  - `PrazoDetalhe.dc.html`: faixa só com a empresa.
  - Novo `PrazosEmpresa.dc.html`, copiando a parte de prazos do `ModuloAmbiental` de hoje antes de editá-lo.
- `docs/decisoes.md`: **D020 — Prazos da empresa, sem módulo**. Contexto, decisão, por quê (o prazo é da empresa e de um órgão; o módulo só confundia e colocava prazos no Controle de Qualidade) e o descartado (`module` opcional).
- `docs/06-perguntas-em-aberto.md`: C20 já anotada em 2026-12-03; acrescentar "implementado na task 025".
- `docs/05-roadmap.md`, Fase 1: no item "Habilitar módulos por empresa", trocar "(a tela de cada módulo vem com os prazos)" por "(prazos movidos para a empresa na task 025)".
