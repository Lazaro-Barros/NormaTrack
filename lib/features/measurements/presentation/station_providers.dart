import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/local_measurement_repository.dart'
    show measurementRepositoryProvider;
import '../data/local_treatment_station_repository.dart'
    show treatmentStationRepositoryProvider;
import '../domain/measurement_context.dart';
import '../domain/measurement_parameter.dart';
import '../domain/treatment_station.dart';

/// Estações da empresa, desativadas incluídas, na ordem de exibição.
final stationsProvider = StreamProvider.autoDispose
    .family<List<TreatmentStation>, String>(
      (ref, companyId) => ref
          .watch(treatmentStationRepositoryProvider)
          .watchStations(companyId, includeArchived: true),
    );

/// Parâmetros de todas as estações de um tipo da empresa, desativados
/// incluídos; quem usa filtra pela estação.
final stationParametersProvider = StreamProvider.autoDispose
    .family<
      List<MeasurementParameter>,
      ({String companyId, MeasurementContext context})
    >(
      (ref, key) => ref
          .watch(measurementRepositoryProvider)
          .watchParameters(key.companyId, key.context, includeArchived: true),
    );
