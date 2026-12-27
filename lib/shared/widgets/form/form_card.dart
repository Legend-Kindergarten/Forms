import '../../../core/manager/app_imports.dart';

/// White card that holds a form.
class FormCard extends StatelessWidget {
  const FormCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(40.wd),
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(20.rd),
      boxShadow: const [
        BoxShadow(
          color: Color(0x14003249),
          blurRadius: 28,
          offset: Offset(0, 10),
        ),
      ],
    ),
    // Lets checkboxes and list tiles paint their tap effect above the card.
    child: Material(type: MaterialType.transparency, child: child),
  );
}
