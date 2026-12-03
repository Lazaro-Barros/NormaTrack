# 02 — Requisitos

Identificadores no formato `RF-<ÁREA>-<nº>` para rastrear requisitos em tasks e commits. Itens marcados com **(?)** dependem de resposta em [perguntas em aberto](06-perguntas-em-aberto.md).

## Transversais

### Empresas e módulos

- **RF-EMP-01** — Cadastrar, editar e arquivar empresas.
- **RF-EMP-02** — Habilitar/desabilitar módulos por empresa (Ambiental, Produtos Controlados, Controle de Qualidade).
- **RF-EMP-03** — Exibir para a empresa apenas os módulos habilitados.
- **RF-EMP-04** — Dados cadastrais da empresa: razão social (obrigatória), nome fantasia, CNPJ, inscrição estadual, endereço completo (logradouro, número, complemento, bairro, cidade, UF, CEP), telefone, e-mail e responsável legal (nome, CPF, telefone, e-mail). CNPJ, CPF, e-mail, CEP e telefone são validados quando preenchidos. O CNPJ aceita o formato **alfanumérico** (IN RFB nº 2.229/2024, desde julho de 2026) além do numérico, e não se repete entre empresas não excluídas.
- **RF-EMP-05** — Registros em órgãos: para cada órgão da lista fixa (Prefeitura, Ministério da Agricultura, ANVISA, SEMACE, IBAMA, Secretaria de Meio Ambiente, Conselho de Classe, Polícia Federal, Exército Brasileiro), indicar se a empresa **possui registro** ou **precisa obter**, com nº do registro e validade opcionais. Esses dados alimentam telas condicionais e relatórios. **(?)** relação órgão ↔ módulo (C15). A validade do registro deve gerar alerta como os prazos (C16, confirmado em 2026-12-03; ainda sem task).
- **RF-ANX-01** — Anexos opcionais no prazo e no registro no órgão: arquivos PDF ou fotos, e o nº do documento. Tudo opcional (C13, C36).

### Prazos e alertas

- **RF-PRZ-01** — Todo prazo tem: título, categoria, data de vencimento, antecedência do alerta (dias) e situação (vigente, a vencer, vencido, renovado).
- **RF-PRZ-02** — Antecedência padrão de **150 dias** para licenças, editável por prazo. **(?)** padrão para laudos e manutenções.
- **RF-PRZ-03** — Notificação local no Android ao entrar na janela de alerta. **(?)** frequência de repetição até a renovação.
- **RF-PRZ-04** — Registrar renovação: encerra o ciclo atual e abre o próximo com nova data, mantendo histórico.
- **RF-PRZ-05** — Tela consolidada de próximos vencimentos de todas as empresas.

### Relatórios

- **RF-REL-01** — Exportar lançamentos de um período em planilha (`.xlsx`).
- **RF-REL-02** — Exportar em documento Word (`.docx`) editável, a partir de um modelo. **(?)** existem modelos oficiais por órgão.
- **RF-REL-03** — Compartilhar o arquivo gerado (e-mail, WhatsApp, Drive) pela folha de compartilhamento do Android.

## Módulo Ambiental

### Licenciamento

- **RF-AMB-01** — Licenças ambientais como prazos (RF-PRZ), alerta padrão de 150 dias.

### Automonitoramento

- **RF-AMB-02 — Ruídos**: cadastro de pontos de medição por empresa (exemplo da cliente: 4 pontos); lançamento **semanal** do valor medido em cada ponto. **(?)** unidade e limites.
- **RF-AMB-03 — Resíduos sólidos**: lançamento por classe de resíduo (ex.: Classe I, II-A, II-B) com quantidade gerada no período (**semanal ou mensal**). Exportável. Refinado (C7, task 016): tipos de resíduo dentro de cada classe, em kg, com quantidade gerada **e** armazenada em todas as classes, frequência por tipo (padrão semanal).
- **RF-AMB-04 — Resíduos perigosos**: tipo do resíduo, quantidade **gerada** e quantidade **armazenada** no período. Exportável. Refinado (C7, task 016): são os tipos da Classe I.

### ETE (efluentes) e ETA (água)

Mesma estrutura para as duas estações:

- **RF-AMB-05 — Laudo**: datas em que o laudo deve ser feito, como prazo com alerta.
- **RF-AMB-06 — Manutenção**: equipamentos a comprar/manter, como prazo com alerta e controle de conclusão.
- **RF-AMB-07 — Controle**: lançamento de medições (pH, quantidade de insumo usado no tratamento, outros parâmetros). Exportável. Refinado (C8, C30, task 017): a empresa cadastra as estações (pode haver mais de uma ETE ou ETA); cada produto químico é um parâmetro; ETE semanal, quinzenal ou mensal (pH 6 a 8 e vazão sugeridos); ETA diária nos dias da semana escolhidos em cada estação (pH, cloro e turbidez sugeridos).
- **RF-AMB-08 — Notificação de medição** (pedido do usuário, C30, task 021): cada estação liga ou desliga o aviso de medição, às 8h: a ETA em cada dia de medição e a ETE no último dia do período; o aviso some se a medição já tiver sido lançada.

## Módulo Produtos Controlados

Mesma estrutura para **Polícia Federal** e **Exército**:

- **RF-PCT-01** — Licença como prazo com alerta de renovação.
- **RF-PCT-02** — Cadastro dos produtos controlados da empresa com nome, unidade e um único órgão (Polícia Federal ou Exército).
- **RF-PCT-03** — Registro de entradas e consumos por produto e cálculo do saldo disponível. O produto cadastrado começa sem saldo até a primeira entrada. O app aceita novas entradas e consumos, respeitando o saldo, e apura o total utilizado e o fechamento do mês a partir das movimentações. O fluxo é o mesmo para PF e Exército.
- **RF-PCT-04** — Relatório mensal exportável por órgão.

## Módulo Controle de Qualidade

Exemplo da cliente: indústria de alimentos (biscoito doce, biscoito salgado).

**Versão básica primeiro (C11, 2026-12-03):** o módulo começa só com o registro de produção, para acompanhar as perdas:

- **RF-QUA-00** — Ingredientes da empresa (A, B, C…), comuns a todos os produtos, cada um com unidade (kg, g, t, L, mL, m³ ou unidade). Registro de produção por lote: produto, número do lote, data, quantidade usada de cada ingrediente e volume total produzido, com unidade. Perda do lote = total de ingredientes − volume produzido, calculada só quando tudo está na mesma unidade; com unidades diferentes, o lote fica sem perda calculada (C35).

Os requisitos abaixo, da conversa original, ficam para depois da versão básica.

- **RF-QUA-01** — Cadastro de produtos da empresa.
- **RF-QUA-02** — Compras de matéria-prima no mês: item, quantidade e nota fiscal. A compra de um mês pode ser consumida em outro.
- **RF-QUA-03** — Produção no mês **por lote** (lote A, B, C…).
- **RF-QUA-04** — Vendas no mês por lote.
- **RF-QUA-05** — Estoque por lote como saldo calculado (produzido − vendido), acumulando mês a mês.
- **RF-QUA-06** — Consolidação anual por produto: total produzido, vendido e estoque final.
- **RF-QUA-07** — Laudos de análise opcionais por produto (ex.: refrigerante, cachaça): parâmetros (pH etc.) e valor de cada análise. Exportável.

> A cliente destacou que este é o módulo com mais volume de dados (10 produtos × vários itens por mês).

## Não funcionais

- **RNF-01** — Funciona 100% offline; dados persistidos no dispositivo.
- **RNF-02** — Camada de dados isolada atrás de interfaces de repositório, permitindo trocar o banco local por uma API sem alterar telas e regras.
- **RNF-03** — Dados preparados para sincronização futura: IDs gerados no cliente (UUID), `createdAt`/`updatedAt` e exclusão lógica.
- **RNF-04** — Backup e restauração manual do banco, já que os dados vivem só no aparelho: em Ajustes, "Fazer backup" gera um arquivo `.ntbackup` (cópia do banco) e o envia pela folha de compartilhamento; "Restaurar backup" aceita arquivo da mesma versão do app ou de uma mais antiga, pede confirmação com o resumo e guarda uma cópia dos dados atuais ("Desfazer"). Aviso enquanto nenhum backup foi feito (task 012, C25).
- **RNF-05** — Android: versão mínima a definir **(?)**; permissão de notificação no Android 13+.
- **RNF-06** — Interface em português (pt-BR); datas e números no formato brasileiro.
- **RNF-07** — Distribuição fora da Play Store: APK assinado com keystore própria, publicado como release do GitHub; o app procura versão nova ao abrir (no máximo uma vez por dia) e em Ajustes, baixa o APK e abre o instalador do Android, mantendo os dados. Passo a passo em [08-distribuicao.md](08-distribuicao.md) (task 022).
