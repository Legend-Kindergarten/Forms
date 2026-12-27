import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entities/complaint.dart';
import '../repositories/complaint_repo.dart';

@lazySingleton
class SubmitComplaint {
  final ComplaintRepo _repo;

  SubmitComplaint(this._repo);

  Future<Either<Failure, Unit>> call(Complaint complaint) =>
      _repo.submitComplaint(complaint);
}
