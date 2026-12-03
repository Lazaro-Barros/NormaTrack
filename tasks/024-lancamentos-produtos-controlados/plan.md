# Plano técnico — 024

## Regras confirmadas

- A task 023 fornece produtos por empresa, cada um vinculado a PF ou Exército (C32). O fluxo é igual para ambos.
- Ao criar um produto, o saldo é zero. A pessoa faz a primeira entrada, registra consumos conforme o saldo e pode repetir as duas operações para o mesmo produto.
- O saldo é derivado das movimentações válidas. Uma entrada acrescenta quantidade. Um consumo subtrai, até o limite do estoque disponível. Um consumo igual ao saldo deixa zero.
- A competência é derivada da data das movimentações. Somar as entradas e os consumos do mês e calcular o fechamento a partir do saldo de abertura. Usar o fechamento do mês anterior como abertura do próximo. A soma mensal de consumo é derivada dos registros de consumo.
- Entrada é um registro de estoque. O cadastro de fornecedores, a gestão de compras, a importação de notas e a edição direta do saldo estão fora do escopo.

## Modelo proposto

Uma entidade `ControlledProductMovement` referencia `ControlledProduct` e inclui tipo (`inbound` ou `consumption`), data e quantidade na unidade do produto. Persistir cada movimentação com UUID e datas de auditoria conforme o projeto. O resumo da competência inclui saldo na abertura, entradas, consumos e saldo no fechamento. O saldo não tem coluna persistida.

- **[suposição]** Uma data local por movimento, com a data do dia como padrão. O painel abre no mês atual e permite consultar meses anteriores. A tela distingue o saldo disponível agora do saldo de fechamento histórico.
- **[suposição]** A quantidade de cada movimento é decimal e maior que zero, com representação exata na persistência. A escala deve ser definida antes da migração. A unidade acompanha o produto e fica estável depois da primeira movimentação.
- **[suposição]** A entrada permite referenciar a NF como texto opcional, preservando identificadores como `000` e permitindo uma primeira entrada sem NF para estoque que já existe. Densidade e pureza permanecem como detalhes de compra para refinamento posterior (C33).
- **[suposição]** Se for permitido corrigir uma entrada ou registrar uma movimentação retroativa, validar a sequência completa de saldos a partir da data afetada. Uma correção que deixaria um consumo posterior descoberto deve ser recusada. Definir a política de edição, exclusão e ordenação de registros do mesmo dia antes da implementação.

## Caminho de implementação

1. Definir a política de correção, quantidade e dados opcionais. Usar o repositório de produtos da task 023.
2. Adicionar persistência Drift versionada, teste de migração e interface de repositório. Validar consumo e gravar na mesma transação para preservar o saldo sob operações concorrentes. Incluir as movimentações no backup.
3. No detalhe do produto, apresentar saldo, ações “Dar entrada” e “Registrar consumo” e histórico por mês. Reusar `BandTitle`, `PeriodNavigator`, `SectionCard` e `AppActionBar`.
4. Testar primeira entrada, consumo sem saldo, consumo igual ao saldo, várias entradas e consumos do mesmo produto, isolamento entre produtos e empresas, virada de mês e correções. Verificar Android e rodar `dart format .`, `flutter analyze` e `flutter test`.

O relatório exportável por órgão (RF-PCT-04) é uma entrega separada e reaproveita o resumo mensal.

## Política adotada — 2026-12-02

- **[suposição]** Datas civis locais de 01/01/0001 até hoje, inclusive. O formulário inicia hoje. Aceita data anterior ao cadastro para reconstituir estoque. A data persistida é texto AAAA-MM-DD. A consulta começa no mês atual, permite meses anteriores e apresenta abertura/fechamento iguais no mês sem lançamentos (C33/C34).
- **[suposição]** Até seis dígitos inteiros e três casas decimais (0,001 a 999999,999 por registro). Aceita vírgula ou ponto decimal, sem separador de milhares nem arredondamento. Persistir milésimos como inteiro positivo. Totais e saldos usam BigInt em Dart para que a soma seja exata (C34).
- **[suposição]** O diário é somente de inclusão. A movimentação gravada fica sem edição, exclusão ou estorno. No mesmo dia, cada novo registro entra depois dos já gravados, com posição explícita por produto e data. O histórico apresenta a ordem inversa, do mais recente ao mais antigo. Um lançamento retroativo deve deixar saldo não negativo em toda a sequência, inclusive nos consumos posteriores. Um consumo só usa o saldo disponível na sua posição (C34).
- **[suposição]** Uma NF opcional em texto por entrada, com trim, vazia vira nula. Consumo não aceita NF. Densidade e pureza ficam para refinamento posterior (C33).
- Migração v6 → v7, tabela `controlled_product_movements`: FK de produto, tipo `inbound` ou `consumption`, data, posição, quantidade em milésimos, NF e auditoria. Chave única produto/data/posição. Nenhuma coluna de saldo. Incluir no catálogo validado do backup.
- `watchMovements(companyId, productId)` entrega histórico ordenado e `recordMovement(product, type:, date:, quantity:, invoiceNumber:)` valida escopo, produto ativo, dados e cobertura na mesma transação da inserção. O produto carrega a unidade e o órgão exibidos no formulário; se tiverem mudado antes de gravar, o repositório recusa o lançamento. O domínio puro apura saldo e competência. A UI mantém o mês consultado e, ao salvar, abre o mês do registro. Produto desativado abre em modo leitura para o histórico.
- Testes: cenário dezembro/janeiro, consumo sem entrada, concorrência, sequência retroativa, precisão/NF, escopo, arquivamento, migrações e backup. Verificação Android com dados fictícios.
