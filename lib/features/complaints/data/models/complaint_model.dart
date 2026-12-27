import '../../domain/entities/complaint.dart';

/// Converts a [Complaint] to and from the `complaints` table.
class ComplaintModel extends Complaint {
  const ComplaintModel({
    super.id,
    required super.parentName,
    required super.parentPhone,
    required super.childName,
    required super.classroom,
    required super.complaintType,
    super.incidentDate,
    required super.complaintDetails,
    super.contactPreference,
    super.calledBefore,
    super.desiredAction,
    super.additionalNotes,
    super.status,
    super.priority,
    super.submissionDate,
    super.assignedTo,
    super.resolutionNotes,
    super.resolvedDate,
    super.parentFollowUp,
    super.createdAt,
    super.updatedAt,
  });

  factory ComplaintModel.fromEntity(Complaint complaint) {
    return ComplaintModel(
      id: complaint.id,
      parentName: complaint.parentName,
      parentPhone: complaint.parentPhone,
      childName: complaint.childName,
      classroom: complaint.classroom,
      complaintType: complaint.complaintType,
      incidentDate: complaint.incidentDate,
      complaintDetails: complaint.complaintDetails,
      contactPreference: complaint.contactPreference,
      calledBefore: complaint.calledBefore,
      desiredAction: complaint.desiredAction,
      additionalNotes: complaint.additionalNotes,
      status: complaint.status,
      priority: complaint.priority,
      submissionDate: complaint.submissionDate,
      assignedTo: complaint.assignedTo,
      resolutionNotes: complaint.resolutionNotes,
      resolvedDate: complaint.resolvedDate,
      parentFollowUp: complaint.parentFollowUp,
      createdAt: complaint.createdAt,
      updatedAt: complaint.updatedAt,
    );
  }

  // =========================================
  // Convert Model to JSON
  // =========================================

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_name': parentName,
      'parent_phone': parentPhone,
      'child_name': childName,
      'classroom': classroom,
      'complaint_type': complaintType,
      'incident_date': incidentDate?.toIso8601String().split('T').first,
      'complaint_details': complaintDetails,
      'contact_preference': contactPreference,
      'called_before': calledBefore,
      'desired_action': desiredAction,
      'additional_notes': additionalNotes,
      'status': status.name,
      'priority': priority.name,
      'submission_date': submissionDate?.toIso8601String(),
      'assigned_to': assignedTo,
      'resolution_notes': resolutionNotes,
      'resolved_date': resolvedDate?.toIso8601String(),
      'parent_follow_up': parentFollowUp?.name,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // =========================================
  // Convert JSON to Model
  // =========================================

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      id: json['id'] as String?,

      parentName: json['parent_name'] as String,
      parentPhone: json['parent_phone'] as String,

      childName: json['child_name'] as String,
      classroom: json['classroom'] as String,

      complaintType: json['complaint_type'] as String,
      incidentDate: json['incident_date'] != null
          ? DateTime.parse(json['incident_date'])
          : null,

      complaintDetails: json['complaint_details'] as String,

      contactPreference: json['contact_preference'] as String?,
      calledBefore: json['called_before'] as bool? ?? false,
      desiredAction: json['desired_action'] as String?,
      additionalNotes: json['additional_notes'] as String?,

      status: Status.values.byName(json['status'] as String? ?? 'newComplaint'),

      priority: Priority.values.byName(json['priority'] as String? ?? 'medium'),

      submissionDate: json['submission_date'] != null
          ? DateTime.parse(json['submission_date'])
          : null,

      assignedTo: json['assigned_to'] as String?,
      resolutionNotes: json['resolution_notes'] as String?,

      resolvedDate: json['resolved_date'] != null
          ? DateTime.parse(json['resolved_date'])
          : null,

      parentFollowUp: json['parent_follow_up'] != null
          ? FollowUp.values.byName(json['parent_follow_up'])
          : null,

      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,

      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  // =========================================
  // JSON for Public Complaint Submission
  // =========================================

  Map<String, dynamic> toSubmissionJson() {
    return {
      'parent_name': parentName,
      'parent_phone': parentPhone,
      'child_name': childName,
      'classroom': classroom,
      'complaint_type': complaintType,
      'incident_date': incidentDate?.toIso8601String().split('T').first,
      'complaint_details': complaintDetails,
      'contact_preference': contactPreference,
      'called_before': calledBefore,
      'desired_action': desiredAction,
      'additional_notes': additionalNotes,
    };
  }
}
