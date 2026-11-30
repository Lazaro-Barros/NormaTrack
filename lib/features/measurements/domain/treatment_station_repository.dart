import '../../companies/domain/company_repository.dart';
import 'measurement_context.dart';
import 'measurement_repository.dart';
import 'treatment_station.dart';

abstract interface class TreatmentStationRepository {
  /// Não excluídas; arquivadas só com [includeArchived]. Ordem: tipo (ETE
  /// antes de ETA), nome sem acento/caixa, id.
  Stream<List<TreatmentStation>> watchStations(
    String companyId, {
    bool includeArchived = false,
  });

  /// `null` se não existe ou está excluída.
  Future<TreatmentStation?> findStation(String id);

  /// Cria a estação e os parâmetros padrão do tipo, que cobram a partir de
  /// [today] (data local); na ETA, os dias valem a partir de [today]. Lança
  /// [StationValidationException], [CompanyNotFoundException], [MeasurementModuleNotEnabledException] ou
  /// [ArgumentError] ([context] sem estação).
  Future<TreatmentStation> createStation(
    String companyId,
    MeasurementContext context,
    TreatmentStationInput input, {
    required DateTime today,
  });

  /// Também arquivada; o tipo não muda. Frequência nova vale para os
  /// parâmetros e é recusada (`frequency/locked`) se já há medição; dias novos
  /// valem a partir de [today]. Lança [StationValidationException] ou
  /// [StationNotFoundException].
  Future<TreatmentStation> updateStation(
    String id,
    TreatmentStationInput input, {
    required DateTime today,
  });

  /// Idempotente; não muda os parâmetros. Lança [StationNotFoundException].
  Future<void> archiveStation(String id);

  /// Idempotente. Lança [StationNotFoundException].
  Future<void> unarchiveStation(String id);

  /// Exclusão lógica da estação, dos dias, dos parâmetros e das medições
  /// deles. Lança [StationNotFoundException].
  Future<void> deleteStation(String id);
}
