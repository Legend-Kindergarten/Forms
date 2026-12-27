import '../localization/generated/app_localizations.dart';

/// Form checks shared by every form. Each returns null when the value is valid.
class Validators {
  const Validators(this._l10n);
  final AppLocalizations _l10n;

  static final _separators = RegExp(r'[\s\-]');
  static final _egyptianMobile = RegExp(r'^(\+?20|0)?1[0125]\d{8}$');

  String? requiredText(String? value) =>
      value == null || value.trim().isEmpty ? _l10n.requiredField : null;

  String? requiredSelection(Object? value) =>
      value == null ? _l10n.requiredChoice : null;

  String? egyptianPhone(String? value) {
    final missing = requiredText(value);
    if (missing != null) return missing;

    final digits = value!.trim().replaceAll(_separators, '');
    return _egyptianMobile.hasMatch(digits) ? null : _l10n.invalidPhone;
  }
}
