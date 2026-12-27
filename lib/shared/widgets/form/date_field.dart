import '../../../core/manager/app_imports.dart';

class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.firstDate,
    required this.onChanged,
    this.requiredField = false,
  });
  final String label;
  final String hint;
  final DateTime? value;

  /// The earliest date offered. The latest is always today.
  final DateTime firstDate;
  final ValueChanged<DateTime> onChanged;
  final bool requiredField;

  Future<void> _pickDate(BuildContext context) async {
    final today = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: value ?? today,
      firstDate: firstDate,
      lastDate: today,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primaryContainer,
            secondary: AppColors.secondaryContainer,
          ),
        ),
        child: child!,
      ),
    );

    if (context.mounted && selected != null) onChanged(selected);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FieldLabel(
        label: label,
        requiredField: requiredField,
        helper: requiredField ? null : context.l10n.optional,
      ),
      Gap(8.hg),
      FormField<DateTime>(
        validator: requiredField
            ? (_) => context.validators.requiredSelection(value)
            : null,
        builder: (field) => InkWell(
          onTap: () => _pickDate(context),
          borderRadius: BorderRadius.circular(9.rd),
          child: InputDecorator(
            decoration: AppStyles.inputDecoration(
              icon: Icons.calendar_today_outlined,
            ).copyWith(errorText: field.errorText),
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
      ),
    ],
  );
}
