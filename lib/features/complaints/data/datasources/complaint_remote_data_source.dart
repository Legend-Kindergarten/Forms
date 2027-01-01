import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/complaint_model.dart';

/// The database refused the complaint to stop spam.
class TooManyComplaintsException implements Exception {
  const TooManyComplaintsException();
}

abstract interface class ComplaintRemoteDataSource {
  /// Throws [TooManyComplaintsException] when the spam limit is reached.
  Future<void> insertComplaint(ComplaintModel complaint);
}

@LazySingleton(as: ComplaintRemoteDataSource)
class SupabaseComplaintDataSource implements ComplaintRemoteDataSource {
  final SupabaseClient _supabase;

  SupabaseComplaintDataSource(this._supabase);

  // Parents have no read access, so do not chain `.select()` here.
  @override
  Future<void> insertComplaint(ComplaintModel complaint) async {
    try {
      await _supabase.from('complaints').insert(complaint.toSubmissionJson());
    } on PostgrestException catch (error) {
      if (error.message == 'too_many_complaints') {
        throw const TooManyComplaintsException();
      }
      rethrow;
    }
  }
}
