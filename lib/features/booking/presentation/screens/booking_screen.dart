import '../../../../core/manager/app_imports.dart';

@RoutePage()
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final ScrollController _pageController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Scrollbar(
        thumbVisibility: true,
        interactive: true,
        controller: _pageController,
        child: CustomScrollView(
          controller: _pageController,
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
                          title: 'نموذج التقديم والحجز',
                          subTitle:
                              "نسعد باستقبال طلبات التقديم والحجز، ونتطلع لانضمام طفلكم إلى عائلة Legend",
                          note:
                              "نحرص على مراجعة جميع طلبات التقديم والتواصل مع أولياء الأمور لاستكمال إجراءات الحجز.",
                        ),
                        Gap(28.hg),
                        BookingForm(),
                        Gap(24.hg),
                        const ContactStrip(),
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
