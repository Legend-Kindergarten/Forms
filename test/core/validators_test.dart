import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/validation/validators.dart';

void main() {
  test('accepts Egyptian mobile numbers in the usual formats', () {
    for (final phone in [
      '01012345678',
      '1112345678',
      '+201212345678',
      '201512345678',
      ' 010 1234-5678 ',
    ]) {
      expect(Validators.egyptianPhone(phone), isNull, reason: phone);
    }
  });

  test('rejects missing and wrong phone numbers', () {
    for (final phone in [null, '', '  ', '0131234567', '01312345678', 'abc']) {
      expect(Validators.egyptianPhone(phone), isNotNull, reason: '$phone');
    }
  });

  test('required checks reject empty values only', () {
    expect(Validators.requiredText('  '), isNotNull);
    expect(Validators.requiredText('a'), isNull);
    expect(Validators.requiredSelection(null), isNotNull);
    expect(Validators.requiredSelection(false), isNull);
  });
}
