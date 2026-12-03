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
