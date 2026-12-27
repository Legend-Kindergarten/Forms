import '../../../core/manager/app_imports.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isSubmitting = false,
  });
  final String label;
  final VoidCallback onPressed;
  final bool isSubmitting;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 56.hg,
    child: FilledButton.icon(
      onPressed: isSubmitting ? null : onPressed,
      icon: isSubmitting
          ? SizedBox(
              width: 20.wd,
              height: 20.wd,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.onPrimary,
              ),
            )
          : const Icon(Icons.send_rounded),
      label: Text(isSubmitting ? context.l10n.sending : label),
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryContainer,
        foregroundColor: AppColors.onPrimary,
        padding: EdgeInsets.symmetric(horizontal: 36.wd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.rd),
        ),
        textStyle: AppStyles.textStyle(fontSize: 16, weight: FontWeight.w700),
      ),
    ),
  );
}
