import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/complaint.dart';

abstract interface class ComplaintRepo {
  Future<Either<Failure, Unit>> submitComplaint(Complaint complaint);
}
