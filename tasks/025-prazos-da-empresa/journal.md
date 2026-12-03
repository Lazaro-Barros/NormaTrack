# Journal — 025

Entradas em ordem cronológica, mais recentes no fim. Não apagar entradas antigas.

## 2026-12-03 — Task criada

**Feito**
- Task criada a partir de uma conversa com o usuário. Usando o app, ele notou que os prazos não têm relação com os módulos e que o Controle de Qualidade mostra prazos que a cliente não pediu (o briefing em vídeo e RF-QUA-01..07 não falam de vencimentos nesse módulo).
- Levantamento inicial no código (para o plano):
  - `module` aparece em `lib/features/deadlines/domain/deadline.dart` (entidade e input), `deadline_validation.dart`, `data/deadline_mapper.dart` e `data/local_deadline_repository.dart`. No repositório: filtro opcional em `watchByCompany`, `innerJoin` com `company_modules` em `watchUpcoming` (com o `TODO(RF-EMP-02)` da C20) e `_checkModuleEnabled` em create/update.
  - Telas: `presentation/module_screen.dart` (prazos + seções do Ambiental), `deadline_form_screen.dart` (`_Missing.module`, `moduleFromSlug`), `deadline_detail_screen.dart` (confere `d.module != module` e volta para `AppRoutes.module`), `deadline_providers.dart` (chave `companyId + module`), `dashboard_screen.dart`.
  - Rotas em `lib/app/router.dart` (`…/modulos/:modulo/prazos/…`) e `lib/app/notification_navigation.dart`.
  - Schema atual: `AppDatabase.currentSchemaVersion = 7`. `ModuleNotEnabledException` aparece em cerca de 20 linhas de `lib/` e `test/`.

**Decidido**
- Prazos ficam no nível da empresa, com entrada própria na tela da empresa e fora dos módulos (usuário).
- O campo `module` do prazo é **removido**, e não só tornado opcional (usuário). Categoria e órgão bastam para classificar.
- Consequência: a suposição da C20 de que "prazos de módulo desabilitado somem do painel" deixa de existir. Desligar um módulo não esconde mais nenhum prazo.

**Pendente / dúvidas** (fechar no refinamento, antes do plano)
- Aparência e posição da entrada "Prazos" na tela da empresa: card no topo com o resumo ("2 a vencer · 1 vencido") ou `NavRow` acima dos módulos.
- Agrupar a lista por categoria (como hoje) ou por órgão; filtro por órgão sim ou não.
- O que a faixa do detalhe mostra no lugar de "Empresa · Módulo": só a empresa, ou "Empresa · Órgão".
- Texto do estado vazio do Controle de Qualidade, e se Produtos Controlados sem produtos precisa de um estado vazio novo.
- A migração precisa descartar a coluna com `TableMigration` do drift (SQLite) e o teste deve usar o schema v7 salvo. Confirmar no plano como as tasks anteriores testaram migração.

## 2026-12-03 — Refinamento: entrada "Prazos" na tela da empresa

**Decidido**
- A entrada "Prazos" é um **card com resumo** no topo da tela da empresa, acima dos módulos (usuário). O card mostra a contagem por situação (ex.: "2 a vencer · 1 vencido") e abre a lista de prazos da empresa. Alternativa descartada: uma `NavRow` acima dos módulos.

## 2026-12-03 — Refinamento: agrupamento da lista de prazos

**Decidido**
- A lista de prazos da empresa continua agrupada **por categoria** (Licenças, Laudos, Manutenções), como na tela de módulo de hoje (usuário). **Sem filtro por órgão** nesta task. Alternativas descartadas: seções por órgão (prazo sem órgão cairia em "Sem órgão") e filtro por órgão (a lista de uma empresa é curta).

## 2026-12-03 — Refinamento: faixa do detalhe do prazo

**Decidido**
- A faixa do detalhe do prazo mostra **só o nome da empresa** no lugar de "Empresa · Módulo" (usuário). O órgão continua só no card de dados, seguindo o princípio "Uma informação, um lugar" do design system. Alternativa descartada: "Empresa · Órgão".

## 2026-12-03 — Refinamento: módulos sem prazos

**Decidido**
- Ambiental fica só com Automonitoramento e ETE/ETA; Produtos Controlados fica só com o card "Estoque" (a lista de produtos já tem o aviso "Nenhum produto cadastrado"). O segmentado "Em aberto | Encerrados" e o botão "Novo prazo" saem dos módulos e passam para a lista de prazos da empresa.
- Controle de Qualidade mostra um `EmptyState` com o ícone do módulo (`Icons.science_outlined`), título **"Produtos e lotes em breve"** e texto **"O cadastro de produtos, compras de matéria-prima, lotes e estoque chega numa próxima versão."** (usuário). Alternativa descartada: esconder o módulo da tela da empresa até a Fase 4 (quem habilitou o módulo não entenderia o sumiço).
- Com isso, as dúvidas de tela da entrada de 2026-12-03 ("Task criada") estão fechadas. Resta só a do teste da migração, que é técnica e entra no plano.

## 2026-12-03 — Plano técnico

**Feito**
- `plan.md` escrito a partir do código atual: arquivos afetados, contratos sem `module`, rotas `/empresas/:id/prazos/…`, `CompanyGate`, tela `CompanyDeadlinesScreen`, card "Prazos" com `SituationCounts`, `ModuleScreen` movida para `companies/presentation`, migração v7 → v8 e testes por arquivo.

**Decidido**
- Migração com `m.dropColumn(schema.deadlines, 'module')` (drift 2.35, SQLite embutido ≥ 3.35, nenhum índice ou FK na coluna). Alternativa registrada: `alterTable(TableMigration(...))`. Teste no padrão de `testWithDataIntegrity` dos passos anteriores, mais um teste de restauração de backup v7.
- Três commits: (1) `CompanyGate` e funções de resumo, só adições; (2) a troca inteira, porque tirar o campo quebra a compilação de todas as telas ao mesmo tempo; (3) docs e fechamento.
- O card mostra no título a contagem em aberto ("3 prazos em aberto") e à direita o resumo em `StatusText` ("1 vencido · 2 a vencer", no tom da pior situação). Só vigentes: sem texto à direita, como o `modulePending` de hoje.
- A decisão de projeto vai como D020 no passo 3.

**Status:** planejada.

## 2026-12-03 — Retomada da implementação

**Feito**
- Conferidos o schema 7, a validação de módulo no repositório e os ramos do ModuleGate. Iniciado o passo 1 na main.

## 2026-12-03 — Acesso à empresa e resumo de prazos

**Feito**
- Extraída a leitura da empresa para CompanyGate e adicionados os rótulos de contagem e situação. Testes cobrem a navegação e os casos de singular, plural e prazos vigentes.

**Pendente / dúvidas**
- O comando de verificação do plano para ModuleNotEnabledException também encontra MeasurementModuleNotEnabledException, que protege os lançamentos. A remoção prevista afeta somente a exceção de prazos.

## 2026-12-03 — Versão encontrada no emulador

**Feito**
- O Android informou versão 1.0.3 (versionCode 2004) e o cadastro Empresa_Teste_Atualizacao apareceu na tela Empresas. A tag v1.0.3 declara schema 5. A main, versão 1.0.7+8, declara schema 7.

**Pendente / dúvidas**
- O roteiro pressupõe dados existentes em schema 7. Confirmar com o usuário a instalação intermediária da versão 1.0.7 por cima da 1.0.3, seguida de abertura e backup, antes de instalar a versão da task.

## 2026-12-03 — Preparação do Android e migração

**Feito**
- Com autorização do usuário, instalada a versão 1.0.7 sobre a 1.0.3. A empresa de teste permaneceu cadastrada. O Painel estava vazio e a empresa estava sem módulos.
- Gerados o schema v8 e o passo de migração. O código persistido de Controle de Qualidade é quality_control. O teste usa esse valor.
- Atualizada também a instrução do Painel vazio, que ainda mandava cadastrar prazos dentro de um módulo.

## 2026-12-03 — Verificação do card de prazos

**Feito**
- Build runner e make-migrations geraram o schema 8. A análise passou. Na suíte, a migração v7 → v8 com dois ciclos e um lembrete e a restauração do backup v7 passaram.
- O teste de Produtos Controlados ainda esperava o botão Novo prazo. Atualizada a expectativa para o fluxo da task.

**Pendente / dúvidas**
- No teste do card a 390 px, a combinação “1 vencido · 1 a vencer” estourou a Row em 75 px. NavRow oferece espaço ilimitado ao trailing em escala normal. O plano não especifica alternativa. Proposta para aprovação: limitar a largura do StatusText para que o texto quebre à direita, preservando a contagem e os componentes existentes. Passo 2 sem commit.

**Verificação da base Android**
- O backup pré-atualização está em Download/NormaTrack-task025-v7.ntbackup no emulador. Um receptor de compartilhamento temporário gravou o arquivo localmente. Conferidos no SQLite: integrity_check = ok, user_version = 7, Licenca_v7 com vencimento em 03/12/2026 e cinco lembretes. O emulador segue com o app v7 para o teste de instalação por cima.

## 2026-12-03 — Largura do resumo aprovada

**Decidido**
- Conforme autorizado, o resumo tem largura limitada no NavRow e pode quebrar linha. Com fonte ampliada, o comportamento de empilhamento do próprio widget continua disponível.

## 2026-12-03 — Passo 2 conferido no emulador

**Feito**
- `dart format .`, `flutter analyze` e `flutter test` verdes (803 testes). As buscas do plano por `.module` em `lib/features/deadlines` e por `ModuleNotEnabledException` não retornam nada.
- APK de release instalado por cima da 1.0.7 (schema 7) no emulador. O app abriu sem erro na migração v7 → v8.
- O Painel mostra Licenca_v7 (vence em 03/12/2027) e o toque abre o detalhe com a faixa só com a empresa. Os dois ciclos (o anterior, renovado, venceu em 03/12/2026) e os cinco lembretes foram preservados.
- A tela da empresa mostra o card "Prazos" ("1 prazo em aberto") acima dos módulos. A lista "Prazos" tem a seção Licenças, "Em aberto | Encerrados" e "Novo prazo". O Ambiental mostra só Automonitoramento. O Controle de Qualidade mostra o aviso "Produtos e lotes em breve".

**Pendente / dúvidas**
- No emulador não foram refeitas uma a uma as ações de criar, editar, renovar, concluir, cancelar, reabrir e excluir, nem a restauração do backup v7. Elas ficam cobertas pelos testes de widget e por `restore_integration_test` (backup v7 restaurado em v8).

## 2026-12-03 — Docs e fechamento

**Feito**
- `docs/03-dominio.md`: `Deadline` sem `module` no diagrama, regra "Prazo da empresa" e "Próximos vencimentos" sem depender de módulo.
- `docs/07-design-system.md`: linha Empresa com a seção "Prazos", linha nova "Prazos da empresa", linha Módulo só com os lançamentos e o aviso do Controle de Qualidade, faixa do detalhe só com a empresa.
- Wireframes: `PrazosEmpresa.dc.html` novo, copiado da parte de prazos do `ModuloAmbiental` e organizado em Licenças, Laudos e Manutenções. `ModuloAmbiental` ficou sem o segmentado, os prazos e o FAB. `EmpresaDetalhe` ganhou a seção "Prazos", e as linhas de módulo perderam o subtítulo, como no app. `PrazoDetalhe` mostra só a empresa na faixa. O "voltar" de `PrazoDetalhe`, `PrazoForm` e `PrazoLembrete` aponta para `PrazosEmpresa`. Os quatro foram conferidos no navegador.
- `docs/decisoes.md`: D020. `docs/06-perguntas-em-aberto.md`: C20 marcada como implementada. `docs/05-roadmap.md`: item de módulos aponta para esta task.
- Critérios de aceite marcados. Status → concluída.

**Como verificar**
- `flutter test` (migração v7 → v8, restauração do backup v7, telas e rotas novas) e, no aparelho, instalar por cima de uma versão com schema 7: os prazos aparecem no card "Prazos" da empresa e no Painel.

**Pendente / dúvidas**
- O canvas dos wireframes no Claude (link em `docs/07-design-system.md`) não foi republicado. Ele ainda mostra o layout antigo até ser atualizado.
- C20 segue com duas suposições sem confirmação da cliente: a nova data de uma renovação é posterior à anterior, e excluir o ciclo atual reabre o anterior.

**Refs:** commit ee11e16 · [D020](../../docs/decisoes.md#d020--prazos-da-empresa-sem-módulo)
