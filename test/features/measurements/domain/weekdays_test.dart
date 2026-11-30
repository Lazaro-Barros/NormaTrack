import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

void main() {
  test('máscara: segunda é o bit 0 e domingo o bit 6', () {
    expect(Weekdays([DateTime.monday]).mask, 1);
    expect(Weekdays([DateTime.sunday]).mask, 64);
    expect(Weekdays([1, 2, 3, 4, 5]).mask, 31);
    expect(Weekdays([1, 2, 3, 4, 5, 6, 7]), Weekdays.all);
    expect(Weekdays.all.mask, 127);
    expect(Weekdays([]), Weekdays.none);
    expect(Weekdays.none.isEmpty, isTrue);
  });

  test('contém e lista os dias de segunda a domingo', () {
    final days = Weekdays([DateTime.friday, DateTime.monday, DateTime.friday]);
    expect(days.days, [DateTime.monday, DateTime.friday]);
    expect(days.contains(DateTime.friday), isTrue);
    expect(days.contains(DateTime.tuesday), isFalse);
    expect(Weekdays.fromMask(days.mask), days);
    expect(Weekdays.fromMask(days.mask).hashCode, days.hashCode);
  });

  test('fora de faixa lança', () {
    expect(() => Weekdays([0]), throwsArgumentError);
    expect(() => Weekdays([8]), throwsArgumentError);
    expect(() => Weekdays.fromMask(-1), throwsArgumentError);
    expect(() => Weekdays.fromMask(128), throwsArgumentError);
  });
}
