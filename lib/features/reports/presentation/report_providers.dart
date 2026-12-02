import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../companies/data/local_company_repository.dart';
import '../../measurements/data/local_measurement_repository.dart';
import '../../measurements/data/local_treatment_station_repository.dart';
import '../data/platform_report_share.dart';
import '../domain/load_report.dart';
import '../domain/report.dart';

final loadReportProvider = Provider(
  (ref) => LoadReport(
    ref.watch(companyRepositoryProvider),
    ref.watch(measurementRepositoryProvider),
    ref.watch(treatmentStationRepositoryProvider),
  ),
);

final reportShareProvider = Provider<ReportShare>(
  (ref) => const PlatformReportShare(),
);
