import '../manager/app_imports.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  Validators get validators => Validators(l10n);
}
