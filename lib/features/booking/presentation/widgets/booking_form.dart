import '../../../../core/manager/app_imports.dart';

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final formKey = GlobalKey<FormState>();
  final childNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  DateTime? birthDate;

  @override
  void dispose() {
    childNameController.dispose();
    motherNameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormCard(
      child: Form(
        key: formKey,
        child: TwoColumnFields(
          children: [
            TextFieldBlock(
              label: context.l10n.childFullNameLabel,
              hint: context.l10n.childFullNameHint,
              icon: Icons.child_care_rounded,
              controller: childNameController,
              requiredField: true,
            ),
            DateField(
              label: context.l10n.birthDateLabel,
              hint: context.l10n.birthDateHint,
              value: birthDate,
              firstDate: DateTime(DateTime.now().year - 10),
              onChanged: (date) => setState(() => birthDate = date),
              requiredField: true,
            ),
            TextFieldBlock(
              label: context.l10n.motherNameLabel,
              hint: context.l10n.motherNameHint,
              icon: Icons.person_2_outlined,
              controller: motherNameController,
            ),
            PhoneField(controller: phoneController),
            TextFieldBlock(
              label: context.l10n.addressLabel,
              hint: context.l10n.addressHint,
              icon: Icons.location_on_outlined,
              controller: addressController,
            ),
          ],
        ),
      ),
    );
  }
}
