import 'package:flutter_test/flutter_test.dart';
import 'package:water_intake_tracker/core/utils/validators.dart';

void main() {
  group('Validators', () {
    group('validateWaterAmount', () {
      test('should return null for valid amount', () {
        expect(Validators.validateWaterAmount('250'), null);
        expect(Validators.validateWaterAmount('1000'), null);
        expect(Validators.validateWaterAmount('100'), null);
      });

      test('should return error for empty value', () {
        expect(Validators.validateWaterAmount(''), isNotNull);
        expect(Validators.validateWaterAmount(null), isNotNull);
      });

      test('should return error for invalid number', () {
        expect(Validators.validateWaterAmount('abc'), isNotNull);
        expect(Validators.validateWaterAmount('12.5'), isNotNull);
      });

      test('should return error for zero or negative', () {
        expect(Validators.validateWaterAmount('0'), isNotNull);
        expect(Validators.validateWaterAmount('-100'), isNotNull);
      });

      test('should return error for amount exceeding maximum', () {
        expect(Validators.validateWaterAmount('10000'), isNotNull);
      });
    });

    group('validateDailyGoal', () {
      test('should return null for valid goal', () {
        expect(Validators.validateDailyGoal('2000'), null);
        expect(Validators.validateDailyGoal('1500'), null);
      });

      test('should return error for goal below minimum', () {
        expect(Validators.validateDailyGoal('100'), isNotNull);
      });

      test('should return error for goal above maximum', () {
        expect(Validators.validateDailyGoal('15000'), isNotNull);
      });
    });

    group('validateWeight', () {
      test('should return null for valid weight', () {
        expect(Validators.validateWeight('70'), null);
        expect(Validators.validateWeight('65.5'), null);
      });

      test('should return error for weight below minimum', () {
        expect(Validators.validateWeight('10'), isNotNull);
      });

      test('should return error for weight above maximum', () {
        expect(Validators.validateWeight('400'), isNotNull);
      });
    });

    group('validateAge', () {
      test('should return null for valid age', () {
        expect(Validators.validateAge('25'), null);
        expect(Validators.validateAge('65'), null);
      });

      test('should return error for invalid age', () {
        expect(Validators.validateAge('0'), isNotNull);
        expect(Validators.validateAge('200'), isNotNull);
      });
    });
  });
}
