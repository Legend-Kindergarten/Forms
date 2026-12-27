import 'package:flutter/rendering.dart';

import '../../../../core/manager/app_imports.dart';

@RoutePage()
class ComplaintScreen extends StatefulWidget implements AutoRouteWrapper {
  const ComplaintScreen({super.key});

  @override
  Widget wrappedRoute(BuildContext context) =>
      BlocProvider(create: (context) => getIt<ComplaintCubit>(), child: this);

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

  void _startNewComplaint() {
    context.read<ComplaintCubit>().resetComplaintAttributes();
    _pageController.jumpTo(0);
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
      pageTitle: context.l10n.complaintPageTitle,
      title: context.l10n.complaintTitle,
      subTitle: context.l10n.complaintSubtitle,
      note: context.l10n.complaintNote,
      officeName: context.l10n.complaintOffice,
      form: BlocBuilder<ComplaintCubit, ComplaintState>(
        builder: (context, state) {
          if (state is ComplaintSuccess) {
            return SuccessPanel(
              title: context.l10n.complaintSentTitle,
              message: context.l10n.complaintSentMessage,
              actionLabel: context.l10n.sendAnotherComplaint,
              onAction: _startNewComplaint,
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
