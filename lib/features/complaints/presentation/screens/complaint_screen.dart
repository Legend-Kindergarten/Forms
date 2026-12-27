import 'package:flutter/rendering.dart';

import '../../../../core/manager/app_imports.dart';

@RoutePage()
class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final ScrollController _pageController = ScrollController();
  final GlobalKey _agreementKey = GlobalKey();

  void scrollToAgreement() {
    final context = _agreementKey.currentContext;

    if (context == null) return;

    final renderObject = context.findRenderObject();

    if (renderObject == null) return;

    final viewport = RenderAbstractViewport.of(renderObject);

    final offset = viewport.getOffsetToReveal(
      renderObject,
      0.5, // Center of viewport
    );

    _pageController.animateTo(
      offset.offset,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormPageLayout(
      scrollController: _pageController,
      title: 'نموذج تقديم شكوى أو ملاحظة ولي أمر',
      subTitle:
          'نستقبل الشكاوى حرصاً على سلامة الاطفال وحماية حقوق الأسر العاملين',
      note:
          'حرص وسرية تامة في التعامل مع كافة الملاحظات من قِبل الإدارة الأكاديمية',
      officeName: 'مكتب شكاوى أولياء الأمور — حضانة ليجند الأمريكية',
      form: BlocBuilder<ComplaintCubit, ComplaintState>(
        builder: (context, state) {
          if (state is ComplaintSuccess) {
            return const SuccessPanel(
              title: 'تم تسجيل الشكوى بنجاح',
              message:
                  'شكراً لتواصلكم معنا. تم استلام الملاحظة، وسيتم التواصل معكم عبر الوسيلة المفضلة بعد مراجعتها من الإدارة.',
            );
          }
          return ComplaintsForm(
            agreementKey: _agreementKey,
            scrollToAgreement: scrollToAgreement,
          );
        },
      ),
    );
  }
}
