# Plano técnico — 023

## Contexto

O módulo Produtos controlados já usa `ModuleGate` e `ModuleScreen` para mostrar prazos, incluindo licenças da Polícia Federal e do Exército. `Authority` já fornece os códigos persistidos `federal_police` e `army`. O glossário propõe a entidade `ControlledProduct`. O banco está no schema v5 na base `ed6b5c1`. Ainda não há tabelas, repositório ou tela de cadastro de produtos controlados.

## Proposta em revisão

- O produto pertence à empresa e tem exatamente um órgão. O cadastro usa `Authority.federalPolice` ou `Authority.army`. Ambas as opções usam o mesmo fluxo (C32, confirmado pela cliente em 2026-12-02).
- **[suposição]** Nome e unidade são obrigatórios. Usar a unidade digitada no cadastro, com “kg” como sugestão, pois foi a unidade usada no exemplo da cliente. A unidade vale para as quantidades de uso e estoque.
- A criação não gera uma entrada de estoque. A primeira entrada e as seguintes são registradas na task 024.
- **[suposição]** Desativar preserva o histórico e impede novos lançamentos. Após a primeira movimentação, travar mudanças de unidade e órgão na task 024 para preservar a interpretação do histórico.

## Implementação planejada

1. Definir contratos de domínio Dart em `lib/features/controlled_products/domain/`, incluindo normalização, identidade e filtros.
2. Adicionar persistência Drift e provider do repositório em `data/`. Confirmar a versão atual do schema, gerar migração e validar migração e backup com dados existentes.
3. Oferecer “Produtos cadastrados” no módulo e seguir os padrões de lista e edição de Tipos de resíduo (`SectionCard`, `NavRow`, campos do design system). A rota deve respeitar `ModuleGate`.
4. Testar isolamento por empresa, módulo desabilitado, listagem para ambos os órgãos e rejeição de um órgão fora de PF/Exército, edição e desativação. Rodar formatação, análise e testes conforme o CLAUDE.md.

O vínculo com o órgão está definido. O plano permanece em rascunho para revisão dos campos e das regras de edição e desativação.

## Decisões de implementação — 2026-12-02

- Flutter 3.47.9 e Dart 3.13.7. Sem novas dependências. Gerar com `dart run build_runner build --delete-conflicting-outputs` e `dart run drift_dev make-migrations`.
- Migração v5 → v6: `controlled_products`, UUID e auditoria via `EntityColumns`, FK de empresa, nome, unidade, órgão validado no banco, data de desativação anulável e índice por empresa. O backup usa snapshot do arquivo inteiro e inclui a nova tabela na verificação e no cálculo da última alteração.
- `ControlledProductRepository`: observa a lista por empresa, cria/atualiza o cadastro e alterna a desativação. Toda escrita recebe empresa e valida o módulo habilitado. Produto inexistente, de outra empresa ou excluído gera falha de domínio.
- **[suposição]** Nome e unidade obrigatórios após trim, unidade sugerida kg. Permitir nomes repetidos; o UUID identifica o produto. Pode reativar. Após o primeiro lançamento, só o nome pode ser alterado (C34). A desativação não exclui nem altera movimentações; não há exclusão do produto nessa interface.
- A lista usa `ModuleGate` e separa ativos de desativados. A edição usa formulário com componentes do design system. O acesso pelo módulo aparece junto aos prazos em aberto.
- Testes: repositório em memória, rota com módulo desligado, migração com dados reais de fixture e restauração do backup. Cada etapa segue na main após checagens e autorização do push.
