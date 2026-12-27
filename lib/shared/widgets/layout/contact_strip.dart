import '../../../core/manager/app_imports.dart';

class ContactStrip extends StatelessWidget {
  const ContactStrip({super.key, required this.officeName});
  final String officeName;

  @override
  Widget build(BuildContext context) {
    final children = [
      Row(
        mainAxisSize: .min,
        children: [
          Container(
            width: 9.wd,
            height: 9.wd,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
          ),
          Gap(8.wd),
          Text(
            officeName,
            style: AppStyles.textStyle(
              fontSize: 12,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
      if (!context.isMobile) const Spacer(),
      Row(
        mainAxisSize: .min,
        children: [
          const Icon(
            Icons.support_agent_rounded,
            size: 17,
            color: AppColors.secondary,
          ),
          Gap(5.wd),
          Text(
            context.l10n.parentLine(AppConstants.phone),
            style: AppStyles.textStyle(
              fontSize: 12,
              color: AppColors.primaryContainer,
              weight: FontWeight.w600,
            ),
          ),
        ],
      ),
      if (!context.isMobile) Gap(22.wd),
      Text(
        AppConstants.email,
        textDirection: TextDirection.ltr,
        style: AppStyles.textStyle(
          fontSize: 12,
          color: AppColors.onSurfaceVariant,
        ),
      ),
    ];
    return context.isMobile
        ? Column(children: children)
        : Row(children: children);
  }
}
