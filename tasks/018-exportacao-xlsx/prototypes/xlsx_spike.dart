import 'dart:io';

import 'package:excel/excel.dart';

void main(List<String> args) {
  final book = Excel.createExcel();
  book.rename('Sheet1', 'Relatório');
  final start = DateCellValue(year: 2026, month: 11, day: 30);
  final end = DateCellValue(year: 2026, month: 12, day: 6);
  book['Relatório'].appendRow([TextCellValue('Indústria São José')]);
  for (final name in ['Ruídos', 'Resíduos', 'ETE', 'ETA']) {
    final sheet = book[name];
    sheet.appendRow([start, end, DoubleCellValue(0), DoubleCellValue(110)]);
    sheet.appendRow([start, end, null, TextCellValue('=Sem acesso à estação')]);
    for (final address in ['A1', 'B1', 'A2', 'B2']) {
      sheet.cell(CellIndex.indexByString(address)).cellStyle = CellStyle(
        numberFormat: CustomDateTimeNumFormat(formatCode: 'dd/mm/yyyy'),
      );
    }
  }
  File(args.single).writeAsBytesSync(book.encode()!);
}
