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
              label: 'اسم الطفل بالكامل',
              hint: 'أدخل اسم الطفل ثلاثياً أو رباعياً',
              icon: Icons.child_care_rounded,
              controller: childNameController,
              requiredField: true,
            ),
            DateField(
              label: 'تاريخ ميلاد الطفل',
              hint: 'اختر تاريخ ميلاد الطفل',
              value: birthDate,
              firstDate: DateTime(DateTime.now().year - 10),
              onChanged: (date) => setState(() => birthDate = date),
              requiredField: true,
            ),
            TextFieldBlock(
              label: 'اسم والدة الطفل',
              hint: 'أدخل اسم الأم',
              icon: Icons.person_2_outlined,
              controller: motherNameController,
            ),
            PhoneField(controller: phoneController),
            TextFieldBlock(
              label: 'عنوان الطفل الحالي',
              hint: 'أدخل العنوان',
              icon: Icons.location_on_outlined,
              controller: addressController,
            ),
          ],
        ),
      ),
    );
  }
}
