import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/complaint.dart';
import '../../domain/repositories/complaint_repo.dart';
import '../datasources/complaint_remote_data_source.dart';
import '../models/complaint_model.dart';

@LazySingleton(as: ComplaintRepo)
class ComplaintRepoImpl implements ComplaintRepo {
  final ComplaintRemoteDataSource _remote;

  ComplaintRepoImpl(this._remote);

  @override
  Future<Either<Failure, Unit>> submitComplaint(Complaint complaint) async {
    try {
      await _remote.insertComplaint(ComplaintModel.fromEntity(complaint));
      return const Right(unit);
    } on TooManyComplaintsException {
      return const Left(TooManyComplaintsFailure());
    } catch (_) {
      return const Left(ServerFailure());
    }
  }
}
