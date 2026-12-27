import '../../../core/manager/app_imports.dart';

/// Required Egyptian mobile number.
class PhoneField extends StatelessWidget {
  const PhoneField({super.key, required this.controller, this.label});
  final TextEditingController controller;
  final String? label;

  @override
  Widget build(BuildContext context) => TextFieldBlock(
    label: label ?? context.l10n.phoneLabel,
    hint: '01X XXXX XXXX',
    icon: Icons.phone_iphone_rounded,
    controller: controller,
    requiredField: true,
    keyboardType: TextInputType.phone,
    textDirection: TextDirection.ltr,
    helper: '+20 Egypt',
    validator: context.validators.egyptianPhone,
  );
}
