# Decisões

Registro curto de decisões técnicas. Cada entrada responde: o que foi decidido, por quê e o que foi descartado. Decisões não se apagam; se uma mudar, cria-se uma nova entrada que substitui a antiga.

---

## D001 — Flutter, Android primeiro

**Status:** aceita · 2026-09

App em Flutter com alvo inicial apenas Android. O Flutter mantém aberta a porta para iOS sem reescrita. Focar em uma plataforma reduz a superfície de teste no começo.

## D002 — Banco local com drift, atrás de repositórios

**Status:** aceita · 2026-09

A persistência será em SQLite via `drift`, acessada apenas por implementações de interfaces de repositório definidas no domínio.

- *Por quê:* SQL relacional combina com o domínio (lotes, somatórios, relatórios por período). O drift tem tipagem, migrações e queries reativas. Os repositórios isolam a troca futura por uma API.
- *Descartados:* `sqflite` puro (sem tipagem, mais boilerplate); Hive/Isar (chave-valor/documento, fracos para agregações e com manutenção incerta).

## D003 — IDs UUID e campos de sincronização desde o início

**Status:** aceita · 2026-09

Todas as tabelas terão `id` UUID gerado no app, além de `createdAt`, `updatedAt` e `deletedAt`. Isso custa pouco agora e evita migração dolorosa quando a API e a sincronização chegarem.

## D004 — Alertas por notificação local na fase offline

**Status:** aceita · 2026-09

E-mail exige servidor. Até a API existir, os alertas serão notificações locais, e a tela inicial sempre mostrará prazos a vencer e vencidos.

## D005 — Modelagem híbrida para medições

**Status:** aceita · 2026-09 (detalhada em D015, task 013; resíduos em D016, task 016)

As entidades centrais serão tipadas. Medições (ruído, ETE/ETA, laudos de análise) usarão a estrutura genérica parâmetro + valor. Reavaliar ao fim da Fase 2.

## D006 — applicationId e distribuição por APK

**Status:** aceita · 2026-09

O `applicationId` é `br.com.normatrack.app`. Por enquanto o app não será publicado na Play Store: será distribuído como APK instalado manualmente.

- *Atenção:* para um APK novo atualizar o já instalado sem perder dados, o `applicationId` e a chave de assinatura precisam ser os mesmos. Antes de distribuir, criar uma keystore de release e guardá-la fora do repositório.

## D007 — Órgãos e módulos como enums de domínio

**Status:** aceita · 2026-09-24 (task 002)

`Authority` (os 9 órgãos) e `ModuleType` são enums fixos no domínio. Cada valor tem um `code` estável em texto (`federal_police`, `controlled_products`…), que é o que vai para o banco e para a futura API, e um rótulo pt-BR. `Deadline.authority` reutiliza o mesmo `Authority`.

- *Por quê:* telas condicionais, relatórios por órgão e regras de módulo precisam de valores conhecidos em tempo de compilação. Guardar `code`, e não `name`/`index`, permite renomear o enum sem migração.
- *Descartado:* tabela de órgãos editável pelo usuário, porque o comportamento passaria a depender de dados. Novo órgão = nova versão do app.

## D008 — Convenções de tabela drift

**Status:** aceita · 2026-09-24 (task 002)

- Toda tabela usa o mixin `EntityColumns` (`lib/core/database/converters.dart`): `id` texto (UUID v7 gerado no app) como chave primária, `createdAt`, `updatedAt` e `deletedAt`.
- A classe de linha gerada leva o sufixo `Row` (`@DataClassName('CompanyRow')`), para não colidir com a entidade do domínio. Linhas não saem de `features/*/data`: o mapper converte para entidade.
- Datas-hora em ISO-8601 UTC (`store_date_time_values_as_text`); datas sem hora como texto `AAAA-MM-DD` (`DateOnlyConverter`). Enums gravados pelo `code` (D007), sem `textEnum`.
- Repositórios que expõem agregados de várias tabelas observam todas elas com uma consulta-gatilho (`customSelect(..., readsFrom: {...}).watch()`) e recarregam o agregado. O SQL da consulta-gatilho é **único por repositório** (`SELECT 1 AS companies_changed`, `SELECT 1 AS deadlines_changed`): o drift reaproveita streams com o mesmo SQL e variáveis sem comparar `readsFrom`, e uma consulta repetida passaria a ouvir só as tabelas da primeira (bug achado na task 007).
- *Por quê:* regras do `CLAUDE.md` (UUID, exclusão lógica) num único lugar, e datas que não mudam de dia por fuso.

## D009 — Design system v0.2

**Status:** aceita · 2026-09-29 (task 004)

A interface usa fundo tingido de petróleo (`#E6EFEE`), cards brancos sem borda nem sombra, faixa de cabeçalho em petróleo no topo de toda tela e, em listas de prazos, bloco de data preenchido com a cor forte da situação no lugar do chip. Detalhes em `docs/07-design-system.md`.

- *Por quê:* a v0.1 ficou branca demais e repetia a mesma situação em chip, cor e texto. Cor passa a marcar estrutura (petróleo) e situação (vermelho, âmbar, verde), e cada informação aparece uma vez por item.
- *Descartado:* uma cor por módulo (proposta B). Pode voltar depois sem conflito, porque não usa as cores de situação.

## D010 — Navegação com go_router 17

**Status:** aceita · 2026-09-29 (task 003)

Rotas com `go_router` fixado em `^17.5.0` (`lib/app/router.dart`). Um `StatefulShellRoute` com três ramos (Painel `/painel`, Empresas `/empresas`, Ajustes `/ajustes`) guarda a pilha de cada ramo. O `AppShell` é o `navigatorContainerBuilder`: `IndexedStack` dos ramos (como o `.indexedStack`, mais `HeroMode` desligado nos ramos fora da tela) e a `NavigationBar` embaixo, **sem `Scaffold` próprio**, para que o `Scaffold` de cada tela seja o raiz e o SnackBar apareça acima do FAB dela. Telas internas (`/empresas/nova`, `/empresas/:id`, `/empresas/:id/editar`) usam o navigator raiz (`parentNavigatorKey`) e cobrem a barra, que dá lugar à barra de ações. O `GoRouter` vem do `routerProvider` (Riverpod), sobrescrito nos testes com `createAppRouter(initialLocation: ...)`.

- *Por quê:* navegação declarativa por URL, pilha por aba sem código próprio, e rotas testáveis.
- *Descartado:* `go_router` 18.x, que migrou para os pacotes `material_ui`/`cupertino_ui`, separados do `package:flutter/material.dart` que o app usa (o `Theme` passaria a ser outra classe). Reavaliar quando o app migrar para `material_ui`. Também descartado `go_router_builder` (codegen) enquanto há poucas rotas.

## D011 — Lembretes de prazo em tabela filha

**Status:** aceita · 2026-09-30 (task 006)

Os lembretes de cada prazo ficam em `deadline_reminders` (uma linha por dia de aviso, `(deadline_id, days_before)` único), e não num campo `alertDaysBefore`. O maior valor abre a janela "a vencer"; os demais alimentam as notificações (RF-PRZ-03). Editar a lista reaproveita a linha do mesmo valor, mesmo excluída, como os registros em órgão.

- *Por quê:* o usuário quer vários avisos personalizáveis por prazo (ex.: 150, 30, 10, 3 dias e no dia), e a tabela segue a convenção de linhas com `id` e exclusão lógica (D008), boa para sincronização.
- *Descartado:* a lista numa coluna de texto (`"150,30,10,3,0"`), que não segue a convenção nem permite consultar por dia; e `alertDaysBefore` separado dos lembretes, que seriam duas fontes para a mesma janela.

## D012 — Commits direto na main, sem PR

**Status:** aceita · 2026-11-26

O app tem um único desenvolvedor. Todo trabalho vai em commits direto na `main` e sobe com `git push origin main`, sem branch de task e sem pull request. Cada passo da task vira um commit com `dart format .`, `flutter analyze` e `flutter test` verdes. O rastro de revisão fica nas mensagens de commit (`[task NNN, RF-…]`) e no journal da task.

- *Por quê:* PR só acrescenta passos quando quem escreve e quem revisa é a mesma pessoa.
- *Descartado:* branch por task com PR (usado até a task 009). Volta a valer se entrar outra pessoa no projeto (T6).

## D013 — Notificações locais: planejador, sincronização e limites do Android

**Status:** aceita · 2026-11-26 (task 010)

As notificações de prazo (RF-PRZ-03) usam `flutter_local_notifications` 23 com agendamento **inexato** (`inexactAllowWhileIdle`), sem permissão de alarme exato. Um planejador em Dart puro gera o plano (8h de cada dia de lembrete futuro e semanal depois do vencimento), e um sincronizador substitui **todos** os pendentes a cada mudança, com ids estáveis (FNV-1a de prazo + data + tipo), teto de 400 agendamentos e uma substituição por vez (só a mais recente). O ajuste ligado/desligado fica em `shared_preferences`, fora do banco.

- *Por quê:* refazer o plano inteiro é simples e sempre correto (renovar, concluir, excluir, arquivar, desligar módulo); o teto respeita o limite de 500 alarmes de alguns aparelhos; o ajuste é preferência do aparelho, não dado do domínio.
- *Limite do plugin:* com `DateTimeComponents.dayOfWeekAndTime`, o Android repete a partir da próxima ocorrência do dia da semana contando de agora, ignorando a data de início. Por isso a semanal só é repetitiva quando a primeira ocorrência está a menos de 7 dias; antes disso são 4 avisos semanais avulsos, trocados pela repetição numa abertura futura do app.
- *Exige:* AGP ≥ 9.1.1, compileSdk 37 e desugaring (`android/`).
- *Descartado:* alarme exato; `WorkManager` com checagem diária; tabela drift para o ajuste.

## D014 — Backup é uma cópia do banco SQLite

**Status:** aceita · 2026-11-26 (task 012)

O backup (RNF-04) é uma cópia do banco feita com `VACUUM INTO` num arquivo `NormaTrack-backup-AAAA-MM-DD-HHMM.ntbackup`, entregue pela folha de compartilhamento (`share_plus`). Restaurar escolhe o arquivo com `file_picker`, valida com `sqlite3` só leitura (`user_version` de 1 até o `schemaVersion` do app, tabelas de cada versão, `quick_check`), guarda uma cópia dos dados atuais (`VACUUM INTO`), fecha o `AppDatabase`, troca o arquivo e reabre o banco por uma "época" no Riverpod (`databaseEpochProvider`). Repositórios, telas e a sincronização das notificações se reconstroem sozinhos; um backup antigo é migrado na abertura, e se a abertura falhar o app volta para a cópia. Preferências do aparelho (`shared_preferences`, D013), incluindo a data do último backup, ficam fora do backup.

- *Por quê:* a cópia do arquivo leva tudo, inclusive tabelas futuras, sem código de exportação por tabela; `VACUUM INTO` é consistente com o banco aberto; reabrir pelo provider evita reiniciar o app.
- *Regra para o futuro:* toda nova versão de schema precisa entrar em `_tablesByVersion` (`lib/features/backup/data/local_backup_service.dart`), e a migração drift é o que torna um backup antigo restaurável.
- *Descartado:* exportação JSON (manutenção por tabela, mais risco na importação); copiar o `.sqlite` direto com o banco aberto; reiniciar o app depois de restaurar; escolher pasta com `FilePicker.saveFile`; filtro de extensão no seletor (o Android não conhece o MIME de `.ntbackup`).

## D015 — Medições genéricas por período

**Status:** aceita · 2026-11-27 (task 013)

Ruídos e controle de ETE/ETA usam duas tabelas genéricas: `measurement_parameters` (o que se mede: empresa, contexto `noise`/`effluent`/`water`, nome, unidade, frequência, posição, data de início, limites opcionais, arquivamento) e `measurements` (valor ou justificativa de um parâmetro num período). O período é guardado só pela data de início (`period_start`, `AAAA-MM-DD`), calculada pelo `MeasurementPeriod` do domínio para as frequências diária, semanal (ISO), quinzenal e mensal; um índice parcial único garante uma medição viva por parâmetro e período. As pendências ("A lançar" / "Atrasado") são calculadas no domínio (`pendingLaunches`), nunca gravadas.

- *Por quê:* uma estrutura serve a todos os automonitoramentos com lista de parâmetros variável (ruídos com quantos pontos a empresa tiver, ETE com pH, vazão e produtos); frequência por parâmetro cobre a ETA diária e a ETE semanal, quinzenal ou mensal (C8) sem migração; uma coluna de data ordena e filtra bem para qualquer frequência.
- *Regras:* frequência nova = código novo no enum (sem migração); mudar a frequência de um parâmetro com medições é recusado; medição apagada e relançada vira linha nova (não há lista editável que justifique reaproveitar a linha, como em D011); `value` é `REAL` e a formatação fica na apresentação.
- *Descartado:* tabela por tipo de medição; período como texto `AAAA-Www`/`AAAA-MM`; gravar a situação "pendente"; tabela de estações já na task 013 (entra na 017, quando houver tela para ela).

## D016 — Resíduos na base de medições

**Status:** aceita · 2026-11-30 (task 016)

Resíduos sólidos e perigosos usam a base genérica de [D015](#d015--medições-genéricas-por-período): um **tipo de resíduo** é um `MeasurementParameter` do contexto `waste` com a classe em `waste_class` (`class_i`, `class_ii_a`, `class_ii_b`; perigosos = Classe I, C7), e o lançamento de um tipo num período é um `Measurement` com `value` = quantidade gerada e a coluna nova `stored_value` = quantidade armazenada. Migração v3 → v4 só acrescenta as duas colunas, nulas fora de resíduos. A validação passa a depender do contexto: em `waste`, classe obrigatória, só semanal ou mensal, sem limites, gerada e armazenada juntas e não negativas; fora dele, sem classe nem armazenada.

- *Por quê:* reaproveita períodos, pendências, "sem medição", Painel, backup e exclusão em cascata da empresa; um tipo continua sendo uma linha com tudo do período.
- *Regras:* outro contexto que precise de um segundo valor por medição deve reaproveitar `stored_value` só se o significado couber, ou ganhar coluna própria; a validação por contexto fica em `measurement_validation.dart` (`validateParameter(input, context)`, `validateEntry(entry, context)`) e as frequências aceitas em `MeasurementContext.frequencies`.
- *Descartado:* tabelas próprias de resíduos (duplicariam períodos e pendências); dois parâmetros por tipo, um para gerada e outro para armazenada (permitiria lançar metade e quebraria "um tipo, uma linha"); classe como texto livre.

## D017 — Estações de tratamento e dias de medição

**Status:** aceita · 2026-12-01 (task 017)

ETE e ETA são **estações** (`treatment_stations`: empresa, contexto `effluent` ou `water`, nome, frequência, arquivamento), e cada parâmetro delas aponta para a sua com `measurement_parameters.station_id`. A frequência é da estação e é repetida nos parâmetros, então períodos e pendências da base ([D015](#d015--medições-genéricas-por-período)) continuam lendo só o parâmetro. Os dias de medição da ETA ficam numa tabela filha de **vigências** (`treatment_station_schedules`: estação, `start_date`, máscara de dias): mudar os dias cria (ou atualiza, no mesmo dia) a vigência de hoje, sem tocar nas anteriores. Cada produto químico é um parâmetro. Migração v4 → v5: duas tabelas e uma coluna nula.

- *Por quê:* uma empresa tem várias estações (C8), e nome, limites e pendências são por estação; o usuário pediu que a mudança de dias valha só daqui para frente, o que exige guardar desde quando vale cada escolha (mesmo padrão de tabela filha de [D011](#d011--lembretes-de-prazo-em-tabela-filha)); um parâmetro por produto reaproveita lançamento, "anterior", pendências e exportação.
- *Regras:* contexto com estação (`MeasurementContext.usesStation`) exige `stationId`, a frequência da estação, e conta nome e posição dentro dela; outro contexto não aceita `stationId`. A situação de pendência de um dia vem de `TreatmentStation.chargesOn`. Estação arquivada ou excluída não deve cobrar (task 020).
- *Descartado:* dias numa coluna da estação (reescreveria o passado); histórico de dias em JSON; frequência por parâmetro; tabela própria de produtos ou lista livre por lançamento; parâmetros de ETE/ETA ligados só à empresa.

## D018 — Pendências por estação e lançamento de um valor por linha

**Status:** aceita · 2026-12-02 (task 020)

As pendências de ETE e ETA ([D017](#d017--estações-de-tratamento-e-dias-de-medição)) são **calculadas por estação**: `pendingLaunches` recebe as estações vivas (com as vigências dos dias), agrupa os parâmetros de cada estação, só considera estações ativas e, na ETA, só os períodos em que `TreatmentStation.chargesOn` (dia de medição da vigência daquele dia). `PendingLaunch` e `PendingGroup` levam `stationId` e `stationName`, que o Painel e o módulo usam para uma linha por estação. O repositório de medições junta as estações e as vigências na consulta e observa as duas tabelas. A tela de lançamento de ruídos foi generalizada em `SingleValueLaunch` + `LaunchSpec` (um valor por linha: rascunho, descartar, "sem medição", navegação, salvar), e a tela de estação é outra configuração dela; resíduos (dois valores por linha) ficam à parte.

- *Por quê:* a pendência da ETA depende do dia da semana e da vigência, o que só o domínio sabe; nome e dias da estação têm de refletir mudanças na hora; duas telas de um valor por linha seriam 400 linhas duplicadas com regras sutis (preservar a observação, descartar ao voltar, comparar rascunho com o salvo).
- *Regras:* estação desativada, excluída ou ausente da lista não cobra (nem o passado); o atraso da ETA não tem limite; valor de estação não é negativo (domínio) e tem até seis dígitos inteiros e duas casas (campo); faixa só avisa.
- *Descartado:* gravar a pendência; limitar o atraso da ETA a 30 dias; generalizar também resíduos; copiar a tela de ruídos.

## D019 — Distribuição por GitHub Releases e atualização dentro do app

**Status:** aceita · 2026-12-02 (task 022)

O app não vai para a Play Store. O APK `arm64-v8a` é assinado com uma **keystore própria** e publicado como release do GitHub (`vX.Y.Z`, igual ao `versionName`) no próprio repositório, que é público, junto com um `.sha256` e um `update.json` (versão, nome do APK, tamanho e SHA-256). O app lê `github.com/<repo>/releases/latest/download/update.json` (link que redireciona para o release mais novo, sem API nem token), compara a versão com a instalada (`AppVersion`), baixa e abre o instalador do Android com o `ota_update`. Procura ao abrir (no máximo a cada 24 h, em silêncio se falhar) e em Ajustes > Sobre. `tool/release.sh` faz a publicação; o passo a passo está em [08-distribuicao.md](08-distribuicao.md).

- *Por quê:* um único usuário final, sem custo de conta de desenvolvedor, e a atualização acontece dentro do app, sem outro aplicativo a instalar. O repositório público dispensa embutir um token no app.
- *Regras:* só se oferece release com versão **maior** que a instalada; manifesto com versão fora de `X.Y.Z` ou sem nome de `.apk` é ignorado; o SHA-256 é conferido quando existe; o `versionCode` sobe a cada release. A keystore não pode se perder: mudar de assinatura obriga desinstalar o app e perde os dados locais.
- *Descartado:* Firebase App Distribution (exige o app Firebase App Tester e conta Google); download próprio com `open_filex` (mais código para o mesmo resultado); token do GitHub embutido (inseguro); atualização silenciosa (o Android não permite fora da Play Store); a API `api.github.com/.../releases/latest`, usada até a 1.0.5 (limite de 60 consultas por hora por IP sem token, que se esgota em rede móvel com IP compartilhado: o usuário recebeu "O GitHub limitou as consultas" em 2026-12-03).

## D020 — Prazos da empresa, sem módulo

**Status:** aceita · 2026-12-03 (task 025)

O prazo pertence à **empresa**, não a um módulo. O campo `module` de `Deadline` foi removido (migração v7 → v8). O prazo é classificado pela categoria (licença, laudo, manutenção) e pelo órgão (`authority`). A tela da empresa tem a seção "Prazos", fora dos módulos, que abre "Prazos da empresa" (`/empresas/:id/prazos`). Os módulos mostram só os lançamentos. O Painel e as notificações consideram todo prazo em aberto de empresa não arquivada nem excluída, sem cruzar com os módulos habilitados.

- *Por quê:* o prazo é da empresa diante de um órgão. O módulo só confundia e fazia o Controle de Qualidade mostrar "Novo prazo" com licença, laudo e manutenção, que a cliente não descreveu para esse módulo (RF-QUA-01..07). Substitui as suposições da C20 sobre "qualquer categoria em qualquer módulo" e "prazo de módulo desabilitado some do Painel".
- *Descartado:* manter `module` opcional para uma ligação futura; agrupar ou filtrar a lista por órgão; esconder o Controle de Qualidade até a Fase 4 (ele mostra um aviso).
