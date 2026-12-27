class BookingModel {
  final String? id;

  // Child Information
  final String childName;
  final String childLocation;
  final DateTime birthDate;

  // Parent Information
  final String motherName;
  final String parentPhone;

  final bool inBus;

  BookingModel({
    required this.id,
    required this.childName,
    required this.childLocation,
    required this.birthDate,
    required this.motherName,
    required this.parentPhone,
    required this.inBus,
  });
}
