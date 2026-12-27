part of 'complaint_cubit.dart';

sealed class ComplaintState {}

final class ComplaintInitial extends ComplaintState {}

final class ComplaintLoading extends ComplaintState {}

enum ComplaintErrorReason { missingChoices, sendFailed }

final class ComplaintError extends ComplaintState {
  final ComplaintErrorReason reason;

  ComplaintError(this.reason);
}

final class ComplaintSuccess extends ComplaintState {}

final class ComplaintLoaded extends ComplaintState {
  final String? classroom;
  final String? complaintType;
  final String contactPreference;
  final DateTime? incidentDate;
  final bool calledBefore;
  final bool isAgreed;

  ComplaintLoaded({
    required this.classroom,
    required this.complaintType,
    this.contactPreference = "لا توجد أفضلية (وفق ما تراه الإدارة)",
    required this.incidentDate,
    required this.calledBefore,
    this.isAgreed = false,
  });

  ComplaintLoaded copyWith({
    ValueGetter<String?>? classroom,
    ValueGetter<String?>? complaintType,
    String? contactPreference,
    ValueGetter<DateTime?>? incidentDate,
    bool? calledBefore,
    bool? isAgreed,
  }) {
    return ComplaintLoaded(
      classroom: classroom != null ? classroom() : this.classroom,
      complaintType: complaintType != null
          ? complaintType()
          : this.complaintType,
      contactPreference: contactPreference ?? this.contactPreference,
      incidentDate: incidentDate != null ? incidentDate() : this.incidentDate,
      calledBefore: calledBefore ?? this.calledBefore,
      isAgreed: isAgreed ?? this.isAgreed,
    );
  }
}

final class ComplaintAgreementRequired extends ComplaintState {}
