import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/utils/cubit_async_operations.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/appointment_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapy_call_repository.dart';
import 'package:ilkersevim_async_utils/ilkersevim_async_utils.dart';

class CallState {
  const new({
    required this.isBusy,
    required this.cameraPermissionGranted,
    required this.microphonePermissionGranted,
    required this.appointments,
    this.selectedAppointmentId,
    this.session,
    this.errorMessage,
  });

  final bool isBusy;
  final bool cameraPermissionGranted;
  final bool microphonePermissionGranted;
  final List<Appointment> appointments;
  final String? selectedAppointmentId;
  final CallSession? session;
  final String? errorMessage;

  static const Object _noChange = Object();

  CallState copyWith({
    bool? isBusy,
    bool? cameraPermissionGranted,
    bool? microphonePermissionGranted,
    List<Appointment>? appointments,
    Object? selectedAppointmentId = _noChange,
    Object? session = _noChange,
    String? errorMessage,
  }) => CallState(
    isBusy: isBusy ?? this.isBusy,
    cameraPermissionGranted:
        cameraPermissionGranted ?? this.cameraPermissionGranted,
    microphonePermissionGranted:
        microphonePermissionGranted ?? this.microphonePermissionGranted,
    appointments: appointments ?? this.appointments,
    selectedAppointmentId: identical(selectedAppointmentId, _noChange)
        ? this.selectedAppointmentId
        : selectedAppointmentId as String?,
    session: identical(session, _noChange)
        ? this.session
        : session as CallSession?,
    errorMessage: errorMessage,
  );
}

class CallCubit extends Cubit<CallState> {
  new({
    required this._appointments,
    required this._calls,
    List<Appointment> initialAppointments = const <Appointment>[],
    String? initialAppointmentId,
    TimerService? timerService,
  }) : _timerService = timerService ?? DefaultTimerService(),
       super(
         CallState(
           isBusy: false,
           cameraPermissionGranted: false,
           microphonePermissionGranted: false,
           appointments: initialAppointments,
           selectedAppointmentId: initialAppointmentId,
         ),
       );

  final AppointmentRepository _appointments;
  final TherapyCallRepository _calls;
  final TimerService _timerService;
  final RequestIdGuard _operationGuard = RequestIdGuard();
  TimerDisposable? _expiryHandle;

  bool _scheduleExpiry(CallSession session) {
    _expiryHandle?.dispose();
    final expiresAt = session.expiresAt;
    if (expiresAt == null) return true;
    final remaining = expiresAt.difference(DateTime.now());
    if (remaining <= Duration.zero) return false;
    _expiryHandle = _timerService.runOnce(remaining, () {
      if (isClosed) return;
      _operationGuard.invalidate();
      emit(state.copyWith(isBusy: false, session: null));
    });
    return true;
  }

  @override
  Future<void> close() {
    _expiryHandle?.dispose();
    return super.close();
  }

  bool _isRequestStillActive(int requestId) =>
      !isClosed && _operationGuard.isCurrent(requestId);

  void toggleCameraPermission({required bool granted}) {
    emit(state.copyWith(cameraPermissionGranted: granted));
  }

  void toggleMicrophonePermission({required bool granted}) {
    emit(state.copyWith(microphonePermissionGranted: granted));
  }

  Future<void> refresh() async {
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true));
    await CubitExceptionHandler.executeAsync(
      operation: () => _appointments.listAppointmentsForCurrentRole(),
      onSuccess: (list) {
        if (!_isRequestStillActive(requestId)) return;
        final currentSelection = state.selectedAppointmentId;
        final selected =
            currentSelection != null &&
                list.any((a) => a.id == currentSelection)
            ? currentSelection
            : list.isEmpty
            ? null
            : list.first.id;
        if (selected != currentSelection) _expiryHandle?.dispose();
        emit(
          state.copyWith(
            isBusy: false,
            appointments: list,
            selectedAppointmentId: selected,
            session: selected == state.selectedAppointmentId
                ? CallState._noChange
                : null,
          ),
        );
      },
      onFailure: (failure) {
        if (!_isRequestStillActive(requestId)) return;
        emit(state.copyWith(isBusy: false, errorMessage: failure.message));
      },
      logContext: 'CallCubit.refresh',
      isAlive: () => !isClosed,
    );
  }

  void selectAppointment(String appointmentId) {
    _expiryHandle?.dispose();
    _operationGuard.invalidate();
    emit(
      state.copyWith(
        isBusy: false,
        selectedAppointmentId: appointmentId,
        session: null,
      ),
    );
  }

  Future<void> createSession() async {
    final apptId = state.selectedAppointmentId;
    if (apptId == null) return;
    _expiryHandle?.dispose();
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, session: null));
    await CubitExceptionHandler.executeAsync(
      operation: () => _calls.createSession(appointmentId: apptId),
      onSuccess: (session) {
        if (!_isRequestStillActive(requestId)) return;
        if (!_scheduleExpiry(session)) {
          emit(state.copyWith(isBusy: false, session: null));
          return;
        }
        emit(state.copyWith(isBusy: false, session: session));
      },
      onFailure: (failure) {
        if (!_isRequestStillActive(requestId)) return;
        _expiryHandle?.dispose();
        emit(state.copyWith(isBusy: false, errorMessage: failure.message));
      },
      logContext: 'CallCubit.createSession',
      isAlive: () => !isClosed,
    );
  }

  Future<void> join() async {
    final session = state.session;
    if (session == null) return;
    if (!state.cameraPermissionGranted || !state.microphonePermissionGranted) {
      emit(
        state.copyWith(
          errorMessage: 'Permissions required (camera + microphone)',
        ),
      );
      return;
    }
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true));
    await CubitExceptionHandler.executeAsync(
      operation: () => _calls.join(callSessionId: session.id),
      onSuccess: (updated) {
        if (!_isRequestStillActive(requestId)) return;
        if (!_scheduleExpiry(updated)) {
          emit(state.copyWith(isBusy: false, session: null));
          return;
        }
        emit(state.copyWith(isBusy: false, session: updated));
      },
      onFailure: (failure) {
        if (!_isRequestStillActive(requestId)) return;
        _expiryHandle?.dispose();
        emit(
          state.copyWith(
            isBusy: false,
            session: null,
            errorMessage: failure.message,
          ),
        );
      },
      logContext: 'CallCubit.join',
      isAlive: () => !isClosed,
    );
  }
}
