import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/local_measurement_repository.dart'
    show measurementRepositoryProvider;
import '../data/local_treatment_station_repository.dart'
    show treatmentStationRepositoryProvider;
import '../domain/measurement.dart';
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

/// Parâmetros de uma estação, desativados incluídos, na ordem de exibição.
final stationLaunchParametersProvider = Provider.autoDispose
    .family<
      AsyncValue<List<MeasurementParameter>>,
      ({String companyId, MeasurementContext context, String stationId})
    >(
      (ref, key) => ref
          .watch(
            stationParametersProvider((
              companyId: key.companyId,
              context: key.context,
            )),
          )
          .whenData(
            (list) => [
              for (final p in list)
                if (p.stationId == key.stationId) p,
            ],
          ),
    );

/// Todas as medições do tipo de estação da empresa, por período.
final stationMeasurementsProvider = StreamProvider.autoDispose
    .family<
      List<Measurement>,
      ({String companyId, MeasurementContext context})
    >(
      (ref, key) => ref
          .watch(measurementRepositoryProvider)
          .watchMeasurements(key.companyId, key.context),
    );
