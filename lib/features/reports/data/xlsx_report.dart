import 'package:excel/excel.dart';

import '../../../core/utils/br_documents.dart';
import '../../measurements/domain/measurement_context.dart';
import '../domain/report.dart';

List<int> encodeXlsxReport(ReportData report) {
  final book = Excel.createExcel();
  book.rename('Sheet1', 'Relatório');
  final cover = book['Relatório'];
  cover.setColumnWidth(0, 23);
  cover.setColumnWidth(1, 79);
  final cnpj = report.company.cnpj;
  cover.appendRow(_textRow(['Relatório ambiental']));
  cover.appendRow(_textRow(['Empresa', report.company.legalName]));
  if (cnpj != null) cover.appendRow(_textRow(['CNPJ', formatCnpj(cnpj)]));
  _appendFilterDate(cover, 'Data inicial', report.request.from);
  _appendFilterDate(cover, 'Data final', report.request.to);
  cover.appendRow(
    _textRow([
      'Conteúdos',
      report.rows.keys
          .map((context) => context.stationLabel ?? context.label)
          .join(', '),
    ]),
  );
  cover.appendRow(
    _textRow([
      'Critério de inclusão',
      'Períodos inteiramente contidos entre as datas do filtro, inclusive.',
    ]),
  );
  if (report.rows.containsKey(MeasurementContext.waste)) {
    cover.appendRow(
      _textRow([
        'Armazenada',
        'Total informado em cada lançamento de resíduo, em kg.',
      ]),
    );
  }

  for (final MapEntry(key: context, value: rows) in report.rows.entries) {
    final sheet = book[context.stationLabel ?? context.label];
    final (headers, widths) = switch (context) {
      MeasurementContext.noise => (
        ['Ponto', 'Unidade', 'Valor'],
        [30.0, 14.0, 15.0],
      ),
      MeasurementContext.waste => (
        ['Classe', 'Tipo', 'Gerada (kg)', 'Armazenada (kg)'],
        [16.0, 30.0, 17.0, 21.0],
      ),
      MeasurementContext.effluent || MeasurementContext.water => (
        ['Estação', 'Parâmetro', 'Unidade', 'Valor'],
        [27.0, 27.0, 14.0, 15.0],
      ),
    };
    sheet.appendRow(
      _textRow([
        'Início',
        'Fim',
        'Frequência',
        ...headers,
        'Situação',
        'Observação / justificativa',
      ]),
    );
    final columnWidths = [15.0, 15.0, 16.0, ...widths, 19.0, 45.0];
    for (var column = 0; column < columnWidths.length; column++) {
      sheet.setColumnWidth(column, columnWidths[column]);
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: column, rowIndex: 0))
          .cellStyle = CellStyle(
        bold: true,
      );
    }
    if (rows.isEmpty) {
      sheet.appendRow(_textRow(['Sem lançamentos no período']));
      continue;
    }
    for (final row in rows) {
      final index = sheet.maxRows;
      final m = row.measurement;
      final p = row.parameter;
      final fields = switch (context) {
        MeasurementContext.noise => [
          TextCellValue(p.name),
          _text(p.unit),
          _number(m.value),
        ],
        MeasurementContext.waste => [
          _text(p.wasteClass?.label),
          TextCellValue(p.name),
          _number(m.value),
          _number(m.stored),
        ],
        MeasurementContext.effluent || MeasurementContext.water => [
          _text(row.station?.name),
          TextCellValue(p.name),
          _text(p.unit),
          _number(m.value),
        ],
      };
      sheet.appendRow([
        _date(row.period.start),
        _date(row.period.end),
        TextCellValue(row.period.frequency.label),
        ...fields,
        TextCellValue(m.isSkipped ? 'Sem medição' : 'Registrado'),
        _text(m.note),
      ]);
      _formatDate(sheet, 0, index);
      _formatDate(sheet, 1, index);
    }
  }

  return book.encode() ?? (throw StateError('Falha ao codificar a planilha'));
}

void _appendFilterDate(Sheet sheet, String label, DateTime value) {
  final row = sheet.maxRows;
  sheet.appendRow([TextCellValue(label), _date(value)]);
  _formatDate(sheet, 1, row);
}

void _formatDate(Sheet sheet, int column, int row) {
  sheet
      .cell(CellIndex.indexByColumnRow(columnIndex: column, rowIndex: row))
      .cellStyle = CellStyle(
    numberFormat: const CustomDateTimeNumFormat(formatCode: 'dd/mm/yyyy'),
  );
}

DateCellValue _date(DateTime value) =>
    DateCellValue(year: value.year, month: value.month, day: value.day);

List<TextCellValue> _textRow(List<String> values) =>
    values.map(TextCellValue.new).toList();
TextCellValue? _text(String? value) =>
    value == null ? null : TextCellValue(value);
DoubleCellValue? _number(double? value) =>
    value == null ? null : DoubleCellValue(value);
