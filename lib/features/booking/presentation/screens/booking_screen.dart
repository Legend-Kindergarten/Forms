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
      title: 'نموذج التقديم والحجز',
      subTitle:
          'نسعد باستقبال طلبات التقديم والحجز، ونتطلع لانضمام طفلكم إلى عائلة Legend',
      note:
          'نحرص على مراجعة جميع طلبات التقديم والتواصل مع أولياء الأمور لاستكمال إجراءات الحجز.',
      officeName: 'مكتب تقديمات أولياء الأمور — حضانة ليجند الأمريكية',
      form: const BookingForm(),
    );
  }
}
