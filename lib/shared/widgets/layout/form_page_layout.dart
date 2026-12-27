import '../../../core/manager/app_imports.dart';

/// The page around every form: header, title, contact details and footer.
class FormPageLayout extends StatelessWidget {
  const FormPageLayout({
    super.key,
    required this.scrollController,
    required this.title,
    required this.subTitle,
    required this.note,
    required this.officeName,
    required this.form,
  });
  final ScrollController scrollController;
  final String title, subTitle, note, officeName;
  final Widget form;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: Scrollbar(
      thumbVisibility: true,
      interactive: true,
      controller: scrollController,
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _TopHeaderDelegate(
              child: TopHeader(logoUrl: AppAssets.legendLogo),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.isMobile ? 35.wd : 48.wd,
                vertical: 40.hg,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 1040.wd),
                  child: Column(
                    children: [
                      IdentityHeader(
                        logoUrl: AppAssets.legendLogo,
                        title: title,
                        subTitle: subTitle,
                        note: note,
                      ),
                      Gap(28.hg),
                      form,
                      Gap(24.hg),
                      ContactStrip(officeName: officeName),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: PageFooter()),
        ],
      ),
    ),
  );
}

class _TopHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _TopHeaderDelegate({required this.child});

  @override
  double get minExtent => 120.hg;

  @override
  double get maxExtent => 120.hg;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _TopHeaderDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}
