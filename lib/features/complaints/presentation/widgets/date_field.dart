import '../../../../core/manager/app_imports.dart';

class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.fullWidth = false,
    required this.hint
  });
  final String label;
  final DateTime? value;
  final VoidCallback onTap;
  final bool fullWidth;
  final String hint;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FieldLabel(label: label, helper: 'اختياري'),
      Gap(8.hg),
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9.rd),
        child: InputDecorator(
          decoration: AppStyles.inputDecoration(
            icon: Icons.calendar_today_outlined,
          ),
          child: Text(
            value == null
                ? hint
                : '${value!.day}/${value!.month}/${value!.year}',
            style: AppStyles.textStyle(
              fontSize: 14,
              color: value == null ? AppColors.outline : AppColors.onSurface,
            ),
          ),
        ),
      ),
    ],
  );
}
