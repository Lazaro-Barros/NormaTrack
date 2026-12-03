# 05 — Roadmap

As fases seguem a lógica dos [três padrões](01-visao-geral.md#os-três-padrões-do-sistema). Primeiro vem **prazo com alerta**, que aparece em todos os módulos e é o que mais evita prejuízo. Depois vêm os lançamentos e, por último, o estoque por lote, que é a parte mais complexa.

## Fase 0 — Fundação

- [x] Projeto Flutter criado no repo, alvo Android, `applicationId` definido
- [ ] Lints (`flutter_lints` ou `very_good_analysis`) e formatação
- [ ] Estrutura de pastas conforme a [arquitetura](04-arquitetura.md)
- [ ] `AppDatabase` (drift) com migração inicial e testes de banco em memória (em parte: schema v1, teste de schema e banco em memória na task 002)
- [x] Riverpod, go_router, tema e localização pt-BR — tasks 001 (tema), 002 (Riverpod) e 003 (go_router e pt-BR)
- [ ] CI simples: `flutter analyze` e `flutter test` a cada push

**Pronto quando:** o app abre em uma tela vazia, com banco criado e pipeline verde.

## Fase 1 — MVP: empresas e prazos

Entrega o padrão "prazo com alerta" para **todos** os módulos de uma vez.

- [x] CRUD de empresas (RF-EMP-01) — tasks 002 e 003 (exclusão pela UI fora do escopo: só arquivar)
- [x] Dados cadastrais e registros em órgãos (RF-EMP-04/05) — tasks 002 e 003
- [x] Habilitar módulos por empresa (RF-EMP-02/03) — tasks 002 e 003 (prazos movidos para a empresa na task 025)
- [x] CRUD de prazos por módulo e categoria: licença ambiental, laudo e manutenção de ETE/ETA, licença PF e licença Exército (RF-PRZ-01/02, RF-AMB-01/05/06, RF-PCT-01) (em parte: domínio e dados na task 006; cadastro, edição e tela do módulo na task 007; detalhe, cancelar, excluir e Encerrados na 008)
- [x] Renovação com histórico (RF-PRZ-04) — tasks 006 (domínio e dados) e 008 (detalhe, renovar, concluir, reabrir)
- [x] Painel de próximos vencimentos (RF-PRZ-05) — task 009
- [x] Notificações locais (RF-PRZ-03) — task 010
- [x] Backup e restauração manual do banco (RNF-04) — task 012 (sem lembrete periódico de backup)
- [x] Distribuição por GitHub Releases com atualização dentro do app (RNF-07) — task 022 (APK assinado, `tool/release.sh` e atualização conferida de ponta a ponta no emulador)

**Pronto quando:** a cliente consegue cadastrar suas empresas e licenças reais e recebe o alerta no celular.

## Fase 2 — Automonitoramento ambiental

- [x] Parâmetros e medições (estrutura genérica do [domínio](03-dominio.md)) — task 013 (domínio, dados, migração v3 e backup; telas nas tasks 014, 015, 016, 017 e 020)
- [x] Ruídos: pontos e lançamento semanal (RF-AMB-02) — task 014 (pendências no Painel na 015)
- [x] Lançamentos pendentes no Painel, de todas as empresas (RF-AMB-02, RF-PRZ-05) — task 015 (com a virada do dia em todas as telas)
- [x] Resíduos sólidos e perigosos (RF-AMB-03/04) — task 016 (tipos por classe, gerada e armazenada, semanal ou mensal; migração v4)
- [x] Controle de ETE/ETA (RF-AMB-07) — estações, parâmetros, dias da ETA e migração v5 na task 017; lançamento, pendências, módulo e Painel na 020 (notificações na 021)
- [ ] Notificações de medição (RF-AMB-08) — task 021
- [x] Exportação `.xlsx` e compartilhamento (RF-REL-01/03) — task 018
- [ ] Prova de conceito de `.docx` a partir de modelo

## Fase 3 — Produtos controlados e relatórios Word

- [x] Produtos controlados e lançamentos mensais PF/Exército (RF-PCT-02/03) — tasks 023 e 024
- [ ] Relatórios mensais por órgão (RF-PCT-04)
- [ ] Exportação `.docx` com os modelos da cliente (RF-REL-02)

## Pendências sem fase

- [ ] Alerta de validade do registro no órgão (RF-EMP-05, C16)
- [ ] Anexos opcionais (PDF ou foto) e nº do documento no prazo e no registro no órgão (RF-ANX-01, C13, C36)

## Fase 4 — Controle de qualidade

- [ ] Versão básica: ingredientes e produção por lote com perdas (RF-QUA-00, C11/C35)

- [ ] Produtos, compras de matéria-prima e lotes (RF-QUA-01/02/03)
- [ ] Vendas por lote e estoque calculado (RF-QUA-04/05)
- [ ] Consolidação anual (RF-QUA-06)
- [ ] Laudos de análise por produto (RF-QUA-07)

## Fase 5 — API (futuro)

- [ ] Backend (candidato natural: Go) com autenticação
- [ ] Repositórios remotos e sincronização offline-first
- [ ] Alertas por e-mail enviados pelo servidor (não pedido: a cliente disse em 2026-12-03 que o aviso no celular basta, C24)
- [ ] Multiusuário e acesso por empresa (não pedido: só a cliente usa o app, C1)
