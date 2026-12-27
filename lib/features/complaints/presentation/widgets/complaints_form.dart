import '../../../../core/manager/app_imports.dart';

class ComplaintsForm extends StatefulWidget {
  const ComplaintsForm({
    super.key,
    required this.agreementKey,
    required this.scrollToAgreement,
  });
  final GlobalKey agreementKey;
  final Function scrollToAgreement;

  @override
  State<ComplaintsForm> createState() => _ComplaintsFormState();
}

class _ComplaintsFormState extends State<ComplaintsForm> {
  final formKey = GlobalKey<FormState>();
  final parentNameController = TextEditingController();
  final phoneController = TextEditingController();
  final childNameController = TextEditingController();
  final detailsController = TextEditingController();
  final desiredActionController = TextEditingController();
  final additionalNotesController = TextEditingController();
  bool agreementRequired = false;
  bool _hasErrors = false;
  String? _language;

  // Shows visible errors in the new language after a language switch.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = context.l10n.localeName;
    if (_language != null && _language != language && _hasErrors) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _hasErrors = !formKey.currentState!.validate();
      });
    }
    _language = language;
  }

  void _submitForm(ComplaintState state) {
    _hasErrors = !formKey.currentState!.validate();
    if (_hasErrors || state is! ComplaintLoaded) return;

    context.read<ComplaintCubit>().submitComplaint(
      Complaint(
        parentName: parentNameController.text,
        parentPhone: phoneController.text,
        childName: childNameController.text,
        classroom: state.classroom ?? "",
        complaintType: state.complaintType ?? "",
        complaintDetails: detailsController.text,
        desiredAction: desiredActionController.text,
        additionalNotes: additionalNotesController.text,
        calledBefore: state.calledBefore,
        incidentDate: state.incidentDate,
        contactPreference: state.contactPreference,
      ),
    );
  }

  @override
  void dispose() {
    parentNameController.dispose();
    phoneController.dispose();
    childNameController.dispose();
    detailsController.dispose();
    desiredActionController.dispose();
    additionalNotesController.dispose();
    super.dispose();
  }

  void _resetForm() {
    formKey.currentState?.reset();

    parentNameController.clear();
    phoneController.clear();
    childNameController.clear();
    detailsController.clear();
    desiredActionController.clear();
    additionalNotesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return FormCard(
      child: BlocConsumer<ComplaintCubit, ComplaintState>(
        listener: (context, state) {
          if (state is ComplaintSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.complaintSent),
                backgroundColor: AppColors.success,
                behavior: .floating,
                showCloseIcon: true,
              ),
            );
            _resetForm();
          }
          if (state is ComplaintError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(switch (state.reason) {
                  ComplaintErrorReason.missingChoices =>
                    context.l10n.chooseClassAndType,
                  ComplaintErrorReason.sendFailed => context.l10n.sendFailed,
                }),
                backgroundColor: AppColors.error,
                behavior: .floating,
                showCloseIcon: true,
              ),
            );
          }
          if (state is ComplaintAgreementRequired) {
            widget.scrollToAgreement();
            setState(() {
              agreementRequired = true;
            });
          }
        },
        buildWhen: (previous, current) {
          return current is ComplaintLoaded;
        },
        builder: (context, state) {
          if (state is ComplaintLoaded) {
            return Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FormSectionHeading(
                    number: context.l10n.familySectionNumber,
                    title: context.l10n.familySectionTitle,
                    subtitle: context.l10n.familySectionSubtitle,
                    icon: Icons.family_restroom_rounded,
                  ),
                  Gap(24.hg),
                  TwoColumnFields(
                    children: [
                      TextFieldBlock(
                        label: context.l10n.parentNameLabel,
                        hint: context.l10n.parentNameHint,
                        icon: Icons.person_outline_rounded,
                        controller: parentNameController,
                        requiredField: true,
                      ),
                      PhoneField(controller: phoneController),
                      TextFieldBlock(
                        label: context.l10n.childNameLabel,
                        hint: context.l10n.childNameHint,
                        icon: Icons.child_care_rounded,
                        controller: childNameController,
                        requiredField: true,
                        helper: context.l10n.childNameHelper,
                      ),
                      DropdownField<String>(
                        label: context.l10n.classroomLabel,
                        hint: context.l10n.classroomHint,
                        icon: Icons.meeting_room_outlined,
                        value: state.classroom,
                        requiredField: true,
                        items: List.generate(
                          AppConstants.educationStages.length,
                          (index) => DropdownMenuItem(
                            value: AppConstants.educationStages[index],
                            child: Text(AppConstants.educationStages[index]),
                          ),
                        ),
                        onChanged: (value) => context
                            .read<ComplaintCubit>()
                            .updateComplaintAttributes(classroom: () => value),
                      ),
                    ],
                  ),
                  SectionDivider(),
                  FormSectionHeading(
                    number: context.l10n.complaintSectionNumber,
                    title: context.l10n.complaintSectionTitle,
                    subtitle: context.l10n.complaintSectionSubtitle,
                    icon: Icons.edit_note_rounded,
                  ),
                  Gap(24.hg),
                  TwoColumnFields(
                    children: [
                      DropdownField<String>(
                        label: context.l10n.complaintTypeLabel,
                        hint: context.l10n.complaintTypeHint,
                        icon: Icons.category_outlined,
                        value: state.complaintType,
                        requiredField: true,
                        items: List.generate(
                          AppConstants.complaintTypes.length,
                          (index) => DropdownMenuItem(
                            value: AppConstants.complaintTypes[index],
                            child: Text(
                              context.l10n.complaintType(
                                AppConstants.complaintTypes[index],
                              ),
                            ),
                          ),
                        ),
                        onChanged: (value) {
                          context
                              .read<ComplaintCubit>()
                              .updateComplaintAttributes(
                                complaintType: () => value,
                              );
                        },
                      ),
                      DateField(
                        label: context.l10n.incidentDateLabel,
                        hint: context.l10n.incidentDateHint,
                        value: state.incidentDate,
                        firstDate: DateTime(2026),
                        onChanged: (date) => context
                            .read<ComplaintCubit>()
                            .updateComplaintAttributes(
                              incidentDate: () => date,
                            ),
                      ),
                      TextFieldBlock(
                        label: context.l10n.detailsLabel,
                        hint: context.l10n.detailsHint,
                        icon: Icons.description_outlined,
                        controller: detailsController,
                        requiredField: true,
                        maxLines: 5,
                        fullWidth: true,
                      ),
                      DropdownField<String>(
                        label: context.l10n.contactLabel,
                        hint: context.l10n.contactHint,
                        icon: Icons.contact_support_outlined,
                        value: state.contactPreference,
                        items: List.generate(
                          AppConstants.contactPreference.length,
                          (index) => DropdownMenuItem(
                            value: AppConstants.contactPreference[index],
                            child: Text(
                              context.l10n.contactPreference(
                                AppConstants.contactPreference[index],
                              ),
                            ),
                          ),
                        ),
                        onChanged: (value) {
                          if (value == null) return;

                          context
                              .read<ComplaintCubit>()
                              .updateComplaintAttributes(
                                contactPreference: value,
                              );
                        },
                      ),
                      DropdownField<bool>(
                        label: context.l10n.calledBeforeLabel,
                        hint: context.l10n.contactHint,
                        icon: Icons.contact_support_outlined,
                        value: state.calledBefore,
                        items: [
                          DropdownMenuItem(
                            value: true,
                            child: Text(context.l10n.yes),
                          ),
                          DropdownMenuItem(
                            value: false,
                            child: Text(context.l10n.no),
                          ),
                        ],
                        onChanged: (value) {
                          context
                              .read<ComplaintCubit>()
                              .updateComplaintAttributes(calledBefore: value);
                        },
                      ),
                      TextFieldBlock(
                        label: context.l10n.desiredActionLabel,
                        hint: context.l10n.desiredActionHint,
                        icon: Icons.task_alt_rounded,
                        maxLines: 3,
                        fullWidth: true,
                        controller: desiredActionController,
                      ),
                      TextFieldBlock(
                        label: context.l10n.additionalNotesLabel,
                        hint: context.l10n.additionalNotesHint,
                        icon: Icons.notes_rounded,
                        controller: additionalNotesController,
                        maxLines: 3,
                        fullWidth: true,
                      ),
                    ],
                  ),
                  Gap(16.hg),
                  CheckboxListTile(
                    key: widget.agreementKey,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: state.isAgreed,
                    onChanged: (value) {
                      context.read<ComplaintCubit>().toggleAgreement(
                        value ?? false,
                      );
                      setState(() {
                        value ?? false
                            ? agreementRequired = false
                            : agreementRequired = true;
                      });
                    },
                    title: Text(
                      context.l10n.agreement,
                      style: AppStyles.textStyle(
                        weight: .w600,
                        color: agreementRequired
                            ? AppColors.error
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  Gap(28.hg),
                  const PrivacyNotice(),
                  Gap(28.hg),
                  Center(
                    child: Column(
                      children: [
                        BlocBuilder<ComplaintCubit, ComplaintState>(
                          builder: (context, state) {
                            return SubmitButton(
                              label: context.l10n.sendComplaint,
                              isSubmitting: state is ComplaintLoading,
                              onPressed: () => _submitForm(state),
                            );
                          },
                        ),
                        Gap(16.hg),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: context.l10n.replyTimeStart),
                              TextSpan(
                                text: context.l10n.replyTime,
                                style: AppStyles.textStyle(
                                  color: AppColors.primaryContainer,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                          style: AppStyles.textStyle(
                            color: AppColors.onSurfaceVariant,
                            fontSize: 13,
                          ),
                          textAlign: .center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}
