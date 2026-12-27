/// Form checks shared by every form. Each returns null when the value is valid.
abstract final class Validators {
  static final _separators = RegExp(r'[\s\-]');
  static final _egyptianMobile = RegExp(r'^(\+?20|0)?1[0125]\d{8}$');

  static String? requiredText(String? value) =>
      value == null || value.trim().isEmpty ? 'هذا الحقل مطلوب' : null;

  static String? requiredSelection(Object? value) =>
      value == null ? 'يرجى الاختيار' : null;

  static String? egyptianPhone(String? value) {
    final missing = requiredText(value);
    if (missing != null) return missing;

    final digits = value!.trim().replaceAll(_separators, '');
    return _egyptianMobile.hasMatch(digits)
        ? null
        : 'يرجى إدخال رقم هاتف مصري صحيح';
  }
}
