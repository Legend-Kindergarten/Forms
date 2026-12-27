import '../../core/manager/app_imports.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key, required this.logoUrl});
  final String logoUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppColors.surfaceBright,
          padding: EdgeInsets.symmetric(horizontal: 48.wd, vertical: 18.hg),
          child: Row(
            children: [
              LogoTitle(logoUrl: logoUrl),
              const Spacer(),

              context.isInRoute(ComplaintRoute())
                  ? ActionButton(
                      title: 'التقديم الآن',
                      onPressed: () =>
                          context.router.replaceAll([BookingRoute()]),
                    )
                  : ActionButton(
                      title: 'تقديم شكوى',
                      onPressed: () =>
                          context.router.replaceAll([ComplaintRoute()]),
                    ),
            ],
          ),
        ),
        Container(
          height: 3.hg,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryContainer,
                AppColors.secondaryContainer,
                AppColors.primaryContainer,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.title, required this.onPressed});

  final String title;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.wd,
      child: FittedBox(
        fit: .scaleDown,
        child: FilledButton.icon(
          onPressed: onPressed,
          icon: Icon(Icons.edit_document, size: 18.rd),
          label: Text(title, style: TextStyle(fontSize: 16.fs)),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.secondaryContainer,
            foregroundColor: AppColors.onSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.rd),
            ),
          ),
        ),
      ),
    );
  }
}
