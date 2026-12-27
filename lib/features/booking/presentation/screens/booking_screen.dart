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
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormPageLayout(
      scrollController: _pageController,
      pageTitle: context.l10n.bookingPageTitle,
      title: context.l10n.bookingTitle,
      subTitle: context.l10n.bookingSubtitle,
      note: context.l10n.bookingNote,
      officeName: context.l10n.bookingOffice,
      form: const BookingForm(),
    );
  }
}
