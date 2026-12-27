import '../../../../core/manager/app_imports.dart';

part 'complaint_state.dart';

@lazySingleton
class ComplaintCubit extends Cubit<ComplaintState> {
  final SubmitComplaint _submitComplaint;

  ComplaintCubit(this._submitComplaint)
    : super(
        ComplaintLoaded(
          classroom: null,
          complaintType: null,
          incidentDate: null,
          calledBefore: false,
          isAgreed: false,
        ),
      );

  Future<void> submitComplaint(Complaint complaint) async {
    if (state is! ComplaintLoaded) return;

    final currentState = state as ComplaintLoaded;

    if (currentState.classroom == "" || currentState.complaintType == "") {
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

    result.fold((failure) {
      emit(ComplaintError(ComplaintErrorReason.sendFailed));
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

  void resetComplaintAttributes() {
    emit(
      ComplaintLoaded(
        classroom: null,
        complaintType: null,
        contactPreference: 'call',
        incidentDate: null,
        calledBefore: false,
      ),
    );
  }
}
