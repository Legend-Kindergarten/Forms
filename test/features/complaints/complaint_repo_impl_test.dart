import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/error/failure.dart';
import 'package:legend_complaint_form/features/complaints/data/repositories/complaint_repo_impl.dart';
import 'package:legend_complaint_form/features/complaints/domain/entities/complaint.dart';

import 'fake_complaint_data_source.dart';

void main() {
  final complaint = Complaint(
    parentName: 'Parent',
    parentPhone: '01012345678',
    childName: 'Child',
    classroom: 'KG 1',
    complaintType: 'باص',
    complaintDetails: 'Details',
    incidentDate: DateTime(2026, 3, 5, 14),
  );

  test('sends only the fields a parent may set', () async {
    final source = FakeComplaintDataSource();

    final result = await ComplaintRepoImpl(source).submitComplaint(complaint);

    expect(result.isRight(), isTrue);
    expect(source.sent.single, {
      'parent_name': 'Parent',
      'parent_phone': '01012345678',
      'child_name': 'Child',
      'classroom': 'KG 1',
      'complaint_type': 'باص',
      'incident_date': '2026-03-05',
      'complaint_details': 'Details',
      'contact_preference': null,
      'called_before': false,
      'desired_action': null,
      'additional_notes': null,
    });
  });

  test('turns an error into a ServerFailure', () async {
    final source = FakeComplaintDataSource()..fails = true;

    final result = await ComplaintRepoImpl(source).submitComplaint(complaint);

    expect(
      result.fold((failure) => failure, (_) => null),
      isA<ServerFailure>(),
    );
  });

  test('tells the spam limit apart from other errors', () async {
    final source = FakeComplaintDataSource()..tooMany = true;

    final result = await ComplaintRepoImpl(source).submitComplaint(complaint);

    expect(
      result.fold((failure) => failure, (_) => null),
      isA<TooManyComplaintsFailure>(),
    );
  });
}
