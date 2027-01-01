import '../../../../core/manager/app_imports.dart';

part 'complaint_state.dart';

@injectable
class ComplaintCubit extends Cubit<ComplaintState> {
  final SubmitComplaint _submitComplaint;

  ComplaintCubit(this._submitComplaint) : super(ComplaintLoaded());

  Future<void> submitComplaint(Complaint complaint) async {
    if (state is! ComplaintLoaded) return;

    final currentState = state as ComplaintLoaded;

    if (currentState.classroom == null || currentState.complaintType == null) {
      emit(ComplaintError(ComplaintErrorReason.missingChoices));
      emit(currentState.copyWith());
      return;
    }

    if (!currentState.isAgreed) {
      emit(ComplaintAgreementRequired());
      emit(currentState.copyWith());
      return;
    }

    emit(ComplaintLoading());

    final result = await _submitComplaint(complaint);
    // The parent may have left the page while it was sending.
    if (isClosed) return;

    result.fold((failure) {
      emit(
        ComplaintError(switch (failure) {
          ServerFailure() => ComplaintErrorReason.sendFailed,
          TooManyComplaintsFailure() => ComplaintErrorReason.tooMany,
        }),
      );
      emit(currentState.copyWith());
    }, (_) => emit(ComplaintSuccess()));
  }

  void updateComplaintAttributes({
    ValueGetter<String?>? classroom,
    ValueGetter<String?>? complaintType,
    String? contactPreference,
    ValueGetter<DateTime?>? incidentDate,
    bool? calledBefore,
  }) {
    if (state is! ComplaintLoaded) return;

    final currentState = state as ComplaintLoaded;

    emit(
      currentState.copyWith(
        classroom: classroom,
        complaintType: complaintType,
        contactPreference: contactPreference,
        incidentDate: incidentDate,
        calledBefore: calledBefore,
      ),
    );
  }

  void toggleAgreement(bool value) {
    if (state is ComplaintLoaded) {
      final currentState = state as ComplaintLoaded;

      emit(currentState.copyWith(isAgreed: value));
    }
  }

  /// Starts a new, empty complaint.
  void resetComplaintAttributes() => emit(ComplaintLoaded());
}
