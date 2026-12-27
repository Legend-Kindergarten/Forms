import '../../../../core/manager/app_imports.dart';

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> with FormMixin {
  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TwoColumnFields(
              children: [
                TextFieldBlock(
                  label: "اسم الطفل بالكامل",
                  hint: 'أدخل اسم الطفل ثلاثياً أو رباعياً',
                  icon: Icons.child_care_rounded,
                  controller: childNameController,
                  requiredField: true,
                  fullWidth: context.isMobile,
                ),
                DateField(
                  label: "تاريخ ميلاد الطفل",
                  hint: 'اختر تاريخ ميلاد الطفل',
                  value: null,
                  onTap: () {
                    //TODO: Pick Date Function & Value
                  },
                  fullWidth: context.isMobile,
                ),
                TextFieldBlock(
                  label: "اسم والدة الطفل",
                  hint: 'أدخل اسم الأم',
                  icon: Icons.person_2_outlined,
                  controller: parentNameController,
                  fullWidth: context.isMobile,
                ),
                TextFieldBlock(
                  label: 'رقم الهاتف للتواصل',
                  hint: '01X XXXX XXXX',
                  icon: Icons.phone_iphone_rounded,
                  controller: phoneController,
                  requiredField: true,
                  keyboardType: TextInputType.phone,
                  textDirection: TextDirection.ltr,
                  helper: '+20 Egypt',
                  fullWidth: context.isMobile,
                  validator: (value) {
                    final phone = value?.trim() ?? '';
                    if (phone.isEmpty) return 'هذا الحقل مطلوب';
                    final digits = phone.replaceAll(RegExp(r'[\s\-]'), '');
                    final egyptian = RegExp(r'^(\+?20|0)?1[0125]\d{8}$');
                    if (!egyptian.hasMatch(digits)) {
                      return 'يرجى إدخال رقم هاتف مصري صحيح';
                    }
                    return null;
                  },
                ),
                TextFieldBlock(
                  label: "عنوان الطفل الحالي",
                  hint: 'أدخل العنوان',
                  icon: Icons.location_on_outlined,
                  controller: detailsController,
                  fullWidth: context.isMobile,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
