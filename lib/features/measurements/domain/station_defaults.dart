import 'measurement_context.dart';

/// Parâmetro criado junto com uma estação nova.
typedef StationDefault = ({
  String name,
  String? unit,
  double? limitMin,
  double? limitMax,
});

/// Parâmetros padrão de cada tipo de estação (C8), na ordem de exibição; o
/// usuário pode editar, desativar ou excluir. Vazio fora de ETE e ETA.
// TODO(RF-AMB-07): unidades de vazão, cloro e turbidez são suposição (C30).
List<StationDefault> stationDefaults(MeasurementContext context) =>
    switch (context) {
      MeasurementContext.effluent => const [
        (name: 'pH', unit: null, limitMin: 6, limitMax: 8),
        (name: 'Vazão', unit: 'm³/dia', limitMin: null, limitMax: null),
      ],
      // A faixa de pH da ETA é possível, mas pouco relevante (C8): sem limites.
      MeasurementContext.water => const [
        (name: 'pH', unit: null, limitMin: null, limitMax: null),
        (name: 'Cloro', unit: 'mg/L', limitMin: null, limitMax: null),
        (name: 'Turbidez', unit: 'uNT', limitMin: null, limitMax: null),
      ],
      MeasurementContext.noise || MeasurementContext.waste => const [],
    };
