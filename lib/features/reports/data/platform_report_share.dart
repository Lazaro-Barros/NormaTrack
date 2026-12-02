import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/utils/date_format.dart';
import '../domain/report.dart';
import 'xlsx_report.dart';

class PlatformReportShare implements ReportShare {
  const PlatformReportShare();

  @override
  Future<void> share(ReportData report) async {
    final bytes = await compute(encodeXlsxReport, report);
    final cache = await getTemporaryDirectory();
    final exports = Directory(p.join(cache.path, 'ambiental-xlsx'));
    await exports.create(recursive: true);
    await _removeExpired(exports);

    final export = await exports.createTemp('relatorio-');
    final request = report.request;
    final name =
        'NormaTrack-ambiental-${isoDate(request.from)}-a-${isoDate(request.to)}.xlsx';
    final file = await File(p.join(export.path, name)).writeAsBytes(bytes);
    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile(
            file.path,
            mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          ),
        ],
      ),
    );
  }

  Future<void> _removeExpired(Directory exports) async {
    final cutoff = DateTime.now().subtract(const Duration(days: 2));
    try {
      await for (final entry in exports.list(followLinks: false)) {
        if (entry is Directory &&
            p.basename(entry.path).startsWith('relatorio-') &&
            (await entry.stat()).modified.isBefore(cutoff)) {
          await entry.delete(recursive: true);
        }
      }
    } on FileSystemException {
      // A limpeza do cache é auxiliar e pode concorrer com a do Android.
    }
  }
}
