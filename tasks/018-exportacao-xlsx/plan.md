# Plano técnico — task 018

## Decisões

- **Intervalo aprovado em 2026-12-02.** A tela abre no mês corrente. As datas inicial e final são inclusivas e somente períodos inteiramente contidos entram na exportação. A semana de 30/11/2026 a 06/12/2026 fica fora do filtro de 01/12/2026 a 02/12/2026. A aba “Relatório” explica o critério.
- **Conteúdo aprovado em 2026-12-02.** Iniciar com Ruídos, Resíduos, ETE e ETA selecionados. Resíduos é uma opção única, com classe em coluna. O formato é Excel.
- **Armazenada [C29].** A cliente definiu o total armazenado como a quantidade que ficou no depósito mais a que entrou no período. O app registra apenas um campo “Armazenada” por tipo e período. Exportar esse campo como o total informado no lançamento. Antes de calcular automaticamente, confirmar se os valores históricos desse campo já foram preenchidos como total. O app não registra separadamente saldo remanescente e entradas.
- **Histórico.** Incluir parâmetros e estações arquivados. Os rótulos e unidades são os do cadastro atual, pois o lançamento guarda referências e valores. “Sem medição” é uma linha gravada com justificativa. Uma pendência sem registro não gera linha.

## Dados e contratos

Criar `lib/features/reports/` com domínio Dart puro, adaptadores de geração/compartilhamento em data e providers e tela em presentation. Sem migração.

- Domínio: `ReportRequest` contém `companyId`, `from`, `to` e `Set<MeasurementContext>`. `ReportRow` reúne `MeasurementPeriod`, `MeasurementParameter`, `Measurement` e `TreatmentStation?`. `ReportData` contém empresa, solicitação e linhas por contexto. Esse modelo pode alimentar a task 019.
- Caso de uso: `LoadReport.call(ReportRequest request)` devolve `Future<ReportData>`. `ReportRequest` normaliza as datas locais. O caso de uso valida a ordem e a seleção. Busca a empresa pelo repositório de empresas. Empresa inexistente ou sem módulo Ambiental retorna erro de domínio. Sem linhas em todos os conteúdos selecionados retorna resultado vazio.
- Reutilizar `MeasurementRepository.watchParameters(..., includeArchived: true).first`, `TreatmentStationRepository.watchStations(..., includeArchived: true).first` e `MeasurementRepository.watchMeasurements(...).first`. Para cada contexto, consultar lançamentos com início entre `from` e `to`. Para cada lançamento, reconstruir `MeasurementPeriod.containing(parameter.frequency, measurement.periodStart)` e manter somente os períodos cujo fim seja até `to`. Cruzar por IDs, nunca por nomes. Uma referência ausente em uma leitura concorrente gera erro recuperável para repetir a exportação.
- Ordenar por início, fim, estação, posição do parâmetro e ID. O estado “Sem medição” vem de `measurement.isSkipped`, preservando zero e notas. O widget usa o caso de uso por provider.

## Arquivo e compartilhamento

- Aba “Relatório” com razão social, CNPJ quando cadastrado, intervalo solicitado e critério de inclusão. Abas selecionadas na ordem Ruídos, Resíduos, ETE, ETA. Uma aba selecionada sem registros tem cabeçalhos e indicação “Sem lançamentos no período”.
- Colunas comuns: início, fim, frequência, situação e observação/justificativa. Ruídos acrescenta ponto, unidade e valor. Resíduos acrescenta classe, tipo, gerada (kg) e armazenada (kg). ETE/ETA acrescentam estação, parâmetro, unidade e valor. Usar datas e números tipados, com textos de cadastro e observações como texto explícito.
- Pacote validado no spike com openpyxl 3.1.5: [excel 4.0.6](https://pub.dev/packages/excel/versions/4.0.6), cuja documentação demonstra células de data, texto e números. Conferir resolução com `flutter pub add 'excel:^4.0.6' --dry-run` e validar um arquivo em leitor independente antes de aprovar o pacote.
- Adaptador `Future<void> share(ReportData report)` gera o arquivo com nome `NormaTrack-ambiental-AAAA-MM-DD-a-AAAA-MM-DD.xlsx` em cache do app, com caminho exclusivo por geração, e usa `SharePlus.instance.share` com MIME `application/vnd.openxmlformats-officedocument.spreadsheetml.sheet`. Gerar bytes em um isolate, manter o arquivo disponível após o retorno da folha e tentar limpar diretórios de exportação com mais de dois dias em novas gerações. Cancelar a folha retorna à tela com os filtros preenchidos. Não exibir confirmação de envio.

## Tela e sequência

1. Validar o pacote e a leitura do arquivo no spike, com as quatro abas, datas, zero, acentos e justificativas.
2. Montar e testar a consulta de dados e a geração do arquivo.
3. Adicionar rota em `lib/app/router.dart` e acionar “Gerar relatório” em `company_detail_screen.dart` quando Ambiental estiver habilitado. Usar o design system e componentes de formulário existentes. Rodapé “Gerar e compartilhar”, com progresso e ação desabilitada enquanto gera. Diferenciar seleção inválida, filtro vazio e falha técnica.
4. Testar no Android com fonte normal e ampliada, abrir a folha e conferir o anexo num leitor. Rodar `dart format .`, `flutter analyze` e `flutter test`. Atualizar o journal durante a execução e o índice e o roadmap no fechamento. Seguir o CLAUDE.md para os commits de implementação.

## Verificação

- Consulta: empresa diferente, contexto desmarcado, inclusão nas duas bordas e exclusão de períodos parciais, semana cruzando o mês, ETA diária, ETE quinzenal, resíduos mensais, arquivados e excluídos, zero e justificativa.
- Arquivo: reabrir bytes, conferir abas, datas tipadas, células numéricas e valor ausente em “Sem medição”. Conferir texto que começa com `=` como texto. Abrir também em leitor independente.
- Widget: filtros iniciais, seleção vazia, progresso, ação desabilitada enquanto compartilha, filtro sem lançamentos, erro de geração simulado e volta com os filtros preservados.
- Android: abrir pelo detalhe da empresa, ajustar datas e seleção, conferir intervalo invertido e filtro vazio, repetir com fonte ampliada, cancelar a folha e abrir o anexo em um destino local.

## Histórico de resíduos

Antes de propor recálculo ou consolidação de períodos, confirmar como o preenchimento histórico foi feito e evitar somar saldos que carregam resíduos de um período para o seguinte.
