# 025 — Prazos da empresa, fora dos módulos

| | |
|---|---|
| **Status** | concluída |
| **Fase** | 1 ([roadmap](../../docs/05-roadmap.md)); revisão do que foi entregue nas tasks 006 a 010 |
| **Requisitos** | RF-PRZ-01/05, RF-EMP-02/03, RF-AMB-01/05/06, RF-PCT-01 |
| **Depende de** | 006, 007, 008, 009, 010 (todas concluídas) |
| **Wireframe** | [EmpresaDetalhe](../../docs/design/wireframes/EmpresaDetalhe.dc.html), [ModuloAmbiental](../../docs/design/wireframes/ModuloAmbiental.dc.html), [PrazoDetalhe](../../docs/design/wireframes/PrazoDetalhe.dc.html), [PrazosEmpresa](../../docs/design/wireframes/PrazosEmpresa.dc.html) |

## Objetivo

Os prazos passam a pertencer à **empresa**, não a um módulo. A tela da empresa ganha uma entrada "Prazos", fora dos módulos, com todos os vencimentos dela num só lugar. Os módulos passam a mostrar só os lançamentos. Assim o Controle de Qualidade deixa de exibir prazos que a cliente não pediu.

## Origem

Usando o app, o usuário percebeu que os prazos não têm relação com os módulos. O caso mais evidente é o Controle de Qualidade: a tela mostra "Novo prazo" com Licença, Laudo e Manutenção, mas nada disso aparece no que a cliente descreveu para o módulo (RF-QUA-01..07). Isso vem da tela genérica de módulo da task 007 e da suposição C20 ("qualquer categoria em qualquer módulo"). Decisão do usuário (2026-12-03): os prazos ficam no nível da empresa e o **campo `module` do prazo é removido**. O prazo é classificado pela categoria e pelo órgão (`authority`), que já existem.

## Escopo

- **Domínio e dados:** remover `module` de `Deadline`/`DeadlineInput`, da validação, do mapper, do filtro de `watchByCompany` e da checagem de módulo habilitado ao criar e editar (`ModuleNotEnabledException` deixa de valer para prazos). Migração drift v7 → v8 que remove a coluna `deadlines.module`, com teste. Um backup de versão anterior continua sendo restaurado.
- **Painel e notificações:** `watchUpcoming` deixa de cruzar com `company_modules`. O prazo aparece enquanto estiver em aberto e a empresa não estiver arquivada nem excluída. As notificações seguem a mesma regra.
- **Tela da empresa:** uma entrada "Prazos", fora da lista de módulos, com o resumo da situação. Ela abre a lista de prazos da empresa, que é a lista de hoje tirada do módulo: seções por categoria, "Em aberto | Encerrados" e "Novo prazo".
- **Rotas:** `/empresas/:id/prazos`, `/prazos/novo`, `/prazos/:prazo` e `/prazos/:prazo/editar`, sem o segmento do módulo. O Painel e a navegação pelas notificações apontam para as rotas novas.
- **Módulos sem prazos:** o Ambiental mantém Automonitoramento e ETE/ETA; Produtos Controlados mantém Estoque; o Controle de Qualidade mostra um estado vazio até a Fase 4.
- **Detalhe do prazo:** a faixa deixa de mostrar o módulo.
- **Docs:** `docs/03-dominio.md` (prazo sem módulo), `docs/07-design-system.md` (inventário de telas), wireframes afetados, nova decisão em `docs/decisoes.md` e C20 atualizada em `docs/06-perguntas-em-aberto.md`.

## Fora de escopo

- Funcionalidades do Controle de Qualidade (Fase 4).
- Novas categorias de prazo, ou categorias restritas por órgão.
- Alerta de validade do registro no órgão (C16) e ligação entre órgão e módulo (C15).
- Filtro da lista de prazos por órgão. Só entra se o refinamento decidir por ele (ver dúvidas no journal).

## Critérios de aceite

- [x] `Deadline` não tem mais o campo módulo. A migração v7 → v8 preserva todos os prazos, lembretes e ciclos de renovação, e tem teste.
- [x] Um backup `.ntbackup` gerado na versão anterior (schema 7) é restaurado sem perder prazos.
- [x] A tela da empresa tem a entrada "Prazos" fora dos módulos, com o resumo da situação, mesmo sem nenhum módulo habilitado.
- [x] A lista de prazos da empresa mantém categorias, "Em aberto | Encerrados", criação, edição, detalhe, renovação, conclusão, cancelamento e exclusão.
- [x] Nenhuma tela de módulo mostra prazos. O Controle de Qualidade mostra um estado vazio.
- [x] O Painel e as notificações mostram os prazos em aberto de empresas ativas, sem depender de módulo habilitado. Tocar num prazo do Painel ou numa notificação abre o detalhe na rota nova.
- [x] Docs e wireframes atualizados, com a decisão registrada e a C20 revista.
- [x] `dart format .`, `flutter analyze` e `flutter test` sem erros

## Links

- [Plano técnico](plan.md) (ponto de partida para implementar) · [Journal](journal.md) · [Protótipos](prototypes/)
