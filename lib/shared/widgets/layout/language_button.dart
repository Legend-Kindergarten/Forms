import '../../../core/manager/app_imports.dart';

/// Switches between Arabic and English. Shows the language it switches to.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<LocaleCubit>().state == LocaleCubit.arabic;

    return TextButton.icon(
      onPressed: context.read<LocaleCubit>().toggle,
      icon: Icon(Icons.language_rounded, size: 18.rd),
      label: Text(isArabic ? 'English' : 'العربية'),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryContainer,
        textStyle: AppStyles.textStyle(fontSize: 14, weight: FontWeight.w600),
      ),
    );
  }
}
