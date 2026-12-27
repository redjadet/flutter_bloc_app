import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';

enum ConnectedTherapyAdminError { accessDenied, unavailable }

class ConnectedTherapyAdminState {
  const new({this.snapshot, this.busy = false, this.error});

  final ConnectedTherapyAdminSnapshot? snapshot;
  final bool busy;
  final ConnectedTherapyAdminError? error;
}

class ConnectedTherapyAdminCubit extends Cubit<ConnectedTherapyAdminState> {
  new(this._repository) : super(const ConnectedTherapyAdminState());

  final ConnectedTherapyAdminRepository _repository;

  Future<void> refresh() => _run();

  Future<void> setVerification({
    required String therapistId,
    required bool verified,
  }) async {
    if (isClosed || state.busy) return;

    final snapshot = state.snapshot;
    if (snapshot == null || state.error != null) return;

    TherapyVerificationCandidate? candidate;
    for (final item in snapshot.candidates) {
      if (item.id == therapistId) {
        candidate = item;
        break;
      }
    }
    if (candidate == null || candidate.verified == verified) return;

    await _run(
      beforeLoad: () => _repository.setVerification(
        therapistId: therapistId,
        verified: verified,
      ),
    );
  }

  Future<void> _run({Future<void> Function()? beforeLoad}) async {
    if (isClosed || state.busy) return;

    emit(
      ConnectedTherapyAdminState(
        snapshot: state.snapshot,
        busy: true,
        error: state.error,
      ),
    );

    try {
      if (beforeLoad != null) {
        await beforeLoad();
        if (isClosed) return;
      }

      final snapshot = await _repository.load();
      if (isClosed) return;

      emit(ConnectedTherapyAdminState(snapshot: snapshot));
    } on ConnectedTherapyAdminFailure catch (failure) {
      if (isClosed) return;
      emit(
        ConnectedTherapyAdminState(
          error: failure.accessDenied
              ? ConnectedTherapyAdminError.accessDenied
              : ConnectedTherapyAdminError.unavailable,
        ),
      );
    } on Object {
      if (isClosed) return;
      emit(
        const ConnectedTherapyAdminState(
          error: ConnectedTherapyAdminError.unavailable,
        ),
      );
    }
  }
}
