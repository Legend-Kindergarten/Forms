import 'package:legend_complaint_form/features/complaints/data/datasources/complaint_remote_data_source.dart';
import 'package:legend_complaint_form/features/complaints/data/models/complaint_model.dart';

class FakeComplaintDataSource implements ComplaintRemoteDataSource {
  final List<Map<String, dynamic>> sent = [];
  bool fails = false;
  bool tooMany = false;

  @override
  Future<void> insertComplaint(ComplaintModel complaint) async {
    if (fails) throw Exception('offline');
    if (tooMany) throw const TooManyComplaintsException();
    sent.add(complaint.toSubmissionJson());
  }
}
