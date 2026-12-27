/// A complaint sent by a parent and followed up by the staff.
class Complaint {
  final String? id;

  // Parent Information
  final String parentName;
  final String parentPhone;

  // Child Information
  final String childName;
  final String classroom;

  // Complaint Information
  final String complaintType;
  final DateTime? incidentDate;
  final String complaintDetails;

  // Additional Information
  final String? contactPreference;
  final bool calledBefore;
  final String? desiredAction;
  final String? additionalNotes;

  // Admin Management
  final Status status;
  final Priority priority;
  final DateTime? submissionDate;
  final String? assignedTo;
  final String? resolutionNotes;
  final DateTime? resolvedDate;
  final FollowUp? parentFollowUp;

  // Timestamps
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Complaint({
    this.id,
    required this.parentName,
    required this.parentPhone,
    required this.childName,
    required this.classroom,
    required this.complaintType,
    this.incidentDate,
    required this.complaintDetails,
    this.contactPreference,
    this.calledBefore = false,
    this.desiredAction,
    this.additionalNotes,
    this.status = Status.newComplaint,
    this.priority = Priority.medium,
    this.submissionDate,
    this.assignedTo,
    this.resolutionNotes,
    this.resolvedDate,
    this.parentFollowUp,
    this.createdAt,
    this.updatedAt,
  });
}

enum Status { newComplaint, inProgress, underReview, closed, resolved }

enum Priority { low, medium, high, critical }

enum FollowUp {
  notContacted,
  contacted,
  contactAttempted,
  notRequired,
  noResponse,
  notSatisfied,
  satisfied,
}
