import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/localization/generated/app_localizations_ar.dart';
import 'package:legend_complaint_form/core/localization/generated/app_localizations_en.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart'
    hide test;

void main() {
  final arabic = AppLocalizationsAr();
  final english = AppLocalizationsEn();
  final latin = RegExp(r'^[\x20-\x7E]+$');

  test('every saved choice has an English label', () {
    for (final value in AppConstants.complaintTypes) {
      expect(english.complaintType(value), matches(latin), reason: value);
    }
    for (final value in AppConstants.contactPreference) {
      expect(english.contactPreference(value), matches(latin), reason: value);
    }
  });

  test('Arabic labels are the saved values', () {
    for (final value in AppConstants.complaintTypes) {
      expect(arabic.complaintType(value), value);
    }
    for (final value in AppConstants.contactPreference) {
      expect(arabic.contactPreference(value), value);
    }
  });
}
