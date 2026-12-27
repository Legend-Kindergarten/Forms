import '../../../../core/manager/app_imports.dart';

class PrivacyNotice extends StatelessWidget {
  const PrivacyNotice({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(18.wd),
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(12.rd),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 42.wd,
          height: 42.wd,
          decoration: const BoxDecoration(
            color: Color(0x1A003249),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.shield_outlined,
            color: AppColors.primaryContainer,
            size: 24,
          ),
        ),
        Gap(14.wd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.privacyNotice,
                style: AppStyles.textStyle(
                  fontSize: 13,
                  color: AppColors.onSurface,
                  height: 1.7,
                ),
              ),
              Gap(6.hg),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: context.l10n.requiredNoteStart),
                    TextSpan(
                      text: '*',
                      style: AppStyles.textStyle(
                        color: AppColors.error,
                        weight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(text: context.l10n.requiredNoteEnd),
                  ],
                ),
                style: AppStyles.textStyle(
                  fontSize: 12,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
