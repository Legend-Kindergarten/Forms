import '../../../core/manager/app_imports.dart';

class SuccessPanel extends StatelessWidget {
  const SuccessPanel({super.key, required this.title, required this.message});
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 48.wd, vertical: 64.hg),
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(20.rd),
      boxShadow: const [
        BoxShadow(
          color: Color(0x14003249),
          blurRadius: 25,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      children: [
        Container(
          width: 88.wd,
          height: 88.wd,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.secondaryContainer.withValues(alpha: .35),
              width: 7.wd,
            ),
          ),
          child: Icon(
            Icons.check_circle_rounded,
            color: AppColors.secondary,
            size: 48.rd,
          ),
        ),
        Gap(22.hg),
        Text(
          title,
          style: AppStyles.textStyle(
            fontSize: 23,
            color: AppColors.primaryContainer,
            weight: FontWeight.w700,
          ),
        ),
        Gap(12.hg),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 560.wd),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: AppStyles.textStyle(
              fontSize: 15,
              color: AppColors.onSurfaceVariant,
              height: 1.8,
            ),
          ),
        ),
      ],
    ),
  );
}
