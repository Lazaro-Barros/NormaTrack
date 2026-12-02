import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/measurements/domain/measurement.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/measurement_validation.dart';
import 'package:normatrack/features/measurements/domain/waste_class.dart';

void main() {
  MeasurementParameterInput input({
    String name = 'Ponto 1',
    String? unit = 'dB(A)',
    double? min,
    double? max,
    DateTime? start,
    MeasurementFrequency frequency = MeasurementFrequency.weekly,
    WasteClass? wasteClass,
  }) => MeasurementParameterInput(
    name: name,
    unit: unit,
    frequency: frequency,
    startDate: start ?? DateTime(2026, 11, 4),
    limitMin: min,
    limitMax: max,
    wasteClass: wasteClass,
  );

  List<ParameterFieldError> errors(
    MeasurementParameterInput i, [
    MeasurementContext context = MeasurementContext.noise,
  ]) => validateParameter(normalizeParameterInput(i), context);

  group('parâmetro', () {
    test('normaliza espaços, unidade vazia e hora', () {
      final n = normalizeParameterInput(
        input(
          name: '  Divisa   norte ',
          unit: '  ',
          start: DateTime(2026, 11, 4, 15, 30),
        ),
      );
      expect(n.name, 'Divisa norte');
      expect(n.unit, isNull);
      expect(n.startDate, DateTime(2026, 11, 4));
      expect(normalizeParameterInput(input(unit: ' mg/L ')).unit, 'mg/L');
    });

    test('válido', () {
      expect(errors(input()), isEmpty);
      expect(errors(input(min: 6, max: 6)), isEmpty);
    });

    test('nome vazio ou só espaços', () {
      expect(errors(input(name: '   ')), [
        const ParameterFieldError(
          ParameterField.name,
          ParameterFieldErrorType.required,
        ),
      ]);
    });

    test('limites invertidos', () {
      expect(errors(input(min: 9, max: 6)), [
        const ParameterFieldError(
          ParameterField.limitMax,
          ParameterFieldErrorType.limitsInverted,
        ),
      ]);
    });

    test('limites não finitos', () {
      expect(errors(input(min: double.nan, max: double.infinity)), [
        const ParameterFieldError(
          ParameterField.limitMin,
          ParameterFieldErrorType.invalid,
        ),
        const ParameterFieldError(
          ParameterField.limitMax,
          ParameterFieldErrorType.invalid,
        ),
      ]);
    });

    test('frequência fora das do contexto', () {
      const invalid = [
        ParameterFieldError(
          ParameterField.frequency,
          ParameterFieldErrorType.invalid,
        ),
      ];
      expect(errors(input(frequency: MeasurementFrequency.daily)), invalid);
      expect(
        errors(
          input(
            frequency: MeasurementFrequency.biweekly,
            wasteClass: WasteClass.classI,
          ),
          MeasurementContext.waste,
        ),
        invalid,
      );
      expect(
        errors(
          input(frequency: MeasurementFrequency.daily),
          MeasurementContext.water,
        ),
        isEmpty,
      );
      expect(
        errors(
          input(frequency: MeasurementFrequency.daily),
          MeasurementContext.effluent,
        ),
        invalid,
      );
      expect(errors(input(), MeasurementContext.water), invalid);
    });

    group('resíduo', () {
      test('válido semanal e mensal, com classe', () {
        for (final f in [
          MeasurementFrequency.weekly,
          MeasurementFrequency.monthly,
        ]) {
          expect(
            errors(
              input(frequency: f, wasteClass: WasteClass.classIIA),
              MeasurementContext.waste,
            ),
            isEmpty,
          );
        }
      });

      test('classe obrigatória', () {
        expect(errors(input(), MeasurementContext.waste), [
          const ParameterFieldError(
            ParameterField.wasteClass,
            ParameterFieldErrorType.required,
          ),
        ]);
      });

      test('classe fora de resíduos é inválida', () {
        expect(errors(input(wasteClass: WasteClass.classI)), [
          const ParameterFieldError(
            ParameterField.wasteClass,
            ParameterFieldErrorType.invalid,
          ),
        ]);
      });

      test('sem limites', () {
        expect(
          errors(
            input(min: 1, max: 2, wasteClass: WasteClass.classI),
            MeasurementContext.waste,
          ),
          [
            const ParameterFieldError(
              ParameterField.limitMin,
              ParameterFieldErrorType.invalid,
            ),
            const ParameterFieldError(
              ParameterField.limitMax,
              ParameterFieldErrorType.invalid,
            ),
          ],
        );
      });

      test('normalização preserva a classe', () {
        expect(
          normalizeParameterInput(input(wasteClass: WasteClass.classIIB))
              .wasteClass,
          WasteClass.classIIB,
        );
      });
    });
  });

  group('entrada', () {
    List<EntryFieldError> entryErrors(
      MeasurementEntry e, [
      MeasurementContext context = MeasurementContext.noise,
    ]) => validateEntry(normalizeEntry(e), context);

    test('valor 0 é válido, com ou sem nota', () {
      expect(entryErrors(const MeasurementEntry(value: 0)), isEmpty);
      expect(
        entryErrors(const MeasurementEntry(value: 61.8, note: 'chuva')),
        isEmpty,
      );
    });

    test('sem valor exige justificativa', () {
      const required = [
        EntryFieldError(EntryField.note, EntryFieldErrorType.required),
      ];
      expect(entryErrors(const MeasurementEntry()), required);
      expect(entryErrors(const MeasurementEntry(note: '   ')), required);
      expect(
        entryErrors(const MeasurementEntry(note: 'Fábrica parada')),
        isEmpty,
      );
    });

    test('valor não finito', () {
      expect(entryErrors(const MeasurementEntry(value: double.nan)), [
        const EntryFieldError(EntryField.value, EntryFieldErrorType.invalid),
      ]);
    });

    test('normaliza a nota', () {
      expect(
        normalizeEntry(const MeasurementEntry(note: '  Fábrica   parada ')),
        const MeasurementEntry(note: 'Fábrica parada'),
      );
      expect(
        normalizeEntry(const MeasurementEntry(value: 1, note: ' ')).note,
        isNull,
      );
    });

    test('armazenada fora de resíduos é inválida', () {
      expect(entryErrors(const MeasurementEntry(value: 1, stored: 2)), [
        const EntryFieldError(EntryField.stored, EntryFieldErrorType.invalid),
      ]);
    });

    test('estações: valor não negativo; ruídos aceitam negativo', () {
      for (final c in [MeasurementContext.effluent, MeasurementContext.water]) {
        expect(entryErrors(const MeasurementEntry(value: -0.5), c), [
          const EntryFieldError(EntryField.value, EntryFieldErrorType.invalid),
        ]);
        expect(entryErrors(const MeasurementEntry(value: 0), c), isEmpty);
        expect(entryErrors(const MeasurementEntry(value: 7.25), c), isEmpty);
      }
      expect(
        entryErrors(
          const MeasurementEntry(value: -1),
          MeasurementContext.noise,
        ),
        isEmpty,
      );
    });

    group('resíduo', () {
      List<EntryFieldError> waste(MeasurementEntry e) =>
          entryErrors(e, MeasurementContext.waste);

      test('gerada e armazenada, 0 vale', () {
        expect(waste(const MeasurementEntry(value: 115, stored: 95)), isEmpty);
        expect(waste(const MeasurementEntry(value: 0, stored: 0)), isEmpty);
      });

      test('só a gerada pede a armazenada', () {
        expect(waste(const MeasurementEntry(value: 310)), [
          const EntryFieldError(
            EntryField.stored,
            EntryFieldErrorType.required,
          ),
        ]);
      });

      test('só a armazenada pede a gerada', () {
        expect(waste(const MeasurementEntry(stored: 20)), [
          const EntryFieldError(EntryField.value, EntryFieldErrorType.required),
        ]);
      });

      test('negativos e não finitos são inválidos', () {
        expect(waste(const MeasurementEntry(value: -1, stored: double.nan)), [
          const EntryFieldError(EntryField.value, EntryFieldErrorType.invalid),
          const EntryFieldError(EntryField.stored, EntryFieldErrorType.invalid),
        ]);
      });

      test('sem medição com justificativa', () {
        expect(waste(const MeasurementEntry(note: 'Nada gerado')), isEmpty);
        expect(waste(const MeasurementEntry()), [
          const EntryFieldError(EntryField.note, EntryFieldErrorType.required),
        ]);
      });

      test('normalização preserva a armazenada', () {
        expect(
          normalizeEntry(const MeasurementEntry(value: 1, stored: 2)).stored,
          2,
        );
      });
    });
  });
}
