import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/complaint_model.dart';

abstract interface class ComplaintRemoteDataSource {
  Future<void> insertComplaint(ComplaintModel complaint);
}

@LazySingleton(as: ComplaintRemoteDataSource)
class SupabaseComplaintDataSource implements ComplaintRemoteDataSource {
  final SupabaseClient _supabase;

  SupabaseComplaintDataSource(this._supabase);

  // Parents have no read access, so do not chain `.select()` here.
  @override
  Future<void> insertComplaint(ComplaintModel complaint) =>
      _supabase.from('complaints').insert(complaint.toSubmissionJson());
}
