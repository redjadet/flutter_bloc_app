import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/utils/cubit_async_operations.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/appointment_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapist_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/client_booking_state.dart';
import 'package:ilkersevim_async_utils/ilkersevim_async_utils.dart';

export 'client_booking_state.dart';

part 'client_booking_cubit_loaders.part.dart';

class ClientBookingCubit extends Cubit<ClientBookingState> {
  new({
    required this._therapists,
    required this._appointments,
    DateTime Function()? availabilityDay,
  }) : _availabilityDay = availabilityDay ?? _defaultAvailabilityDay,
       super(
         const ClientBookingState(
           isBusy: false,
           therapists: <TherapistProfile>[],
           availability: <AvailabilitySlot>[],
           appointments: <Appointment>[],
         ),
       );

  final TherapistRepository _therapists;
  final AppointmentRepository _appointments;
  final RequestIdGuard _operationGuard = RequestIdGuard();
  static DateTime _defaultAvailabilityDay() => DateTime.utc(2026, 4, 22);
  final DateTime Function() _availabilityDay;

  bool _isRequestStillActive(int requestId) =>
      !isClosed && _operationGuard.isCurrent(requestId);

  Future<void> refresh() async {
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, clearErrorMessage: true));
    try {
      await _loadTherapistsBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      await _loadSelectedAvailabilityBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      await _loadAppointmentsBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      emit(state.copyWith(isBusy: false, clearErrorMessage: true));
    } on Object catch (e, st) {
      _handleOperationError(requestId, e, st, 'ClientBookingCubit.refresh');
    }
  }

  Future<void> loadTherapists() async {
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, clearErrorMessage: true));
    try {
      await _loadTherapistsBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      await _loadSelectedAvailabilityBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      emit(state.copyWith(isBusy: false, clearErrorMessage: true));
    } on Object catch (e, st) {
      _handleOperationError(
        requestId,
        e,
        st,
        'ClientBookingCubit.loadTherapists',
      );
    }
  }

  Future<void> selectTherapist(String therapistId) async {
    if (therapistId.trim().isEmpty) {
      _operationGuard.invalidate();
      emit(
        state.copyWith(
          isBusy: false,
          selectedTherapistId: null,
          availability: <AvailabilitySlot>[],
          clearErrorMessage: true,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        selectedTherapistId: therapistId,
        availability: <AvailabilitySlot>[],
      ),
    );
    await loadAvailability(therapistId: therapistId);
  }

  void setPendingBookingSlot(AvailabilitySlot slot) {
    emit(state.copyWith(pendingBookingSlot: slot));
  }

  void clearPendingBookingSlot() {
    emit(state.copyWith(pendingBookingSlot: null));
  }

  Future<void> loadAvailability({required String therapistId}) async {
    if (therapistId.trim().isEmpty) {
      _operationGuard.invalidate();
      emit(
        state.copyWith(
          isBusy: false,
          availability: <AvailabilitySlot>[],
          clearErrorMessage: true,
        ),
      );
      return;
    }
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, clearErrorMessage: true));
    try {
      final slots = await _therapists.listAvailability(
        therapistId: therapistId,
        date: _availabilityDay(),
      );
      if (!_isRequestStillActive(requestId)) return;
      if (state.selectedTherapistId != therapistId) {
        emit(state.copyWith(isBusy: false));
        return;
      }
      emit(
        state.copyWith(
          isBusy: false,
          availability: slots,
          clearErrorMessage: true,
        ),
      );
    } on Object catch (e, st) {
      _handleOperationError(
        requestId,
        e,
        st,
        'ClientBookingCubit.loadAvailability',
      );
    }
  }

  Future<void> loadAppointments() async {
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, clearErrorMessage: true));
    try {
      await _loadAppointmentsBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      emit(state.copyWith(isBusy: false, clearErrorMessage: true));
    } on Object catch (e, st) {
      _handleOperationError(
        requestId,
        e,
        st,
        'ClientBookingCubit.loadAppointments',
      );
    }
  }

  /// Returns `true` when the appointment was created and the list refreshed.
  Future<bool> createAppointmentFromSlot(AvailabilitySlot slot) async {
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, clearErrorMessage: true));
    try {
      await _appointments.createAppointment(
        therapistId: slot.therapistId,
        startAt: slot.startAt,
        endAt: slot.endAt,
        slotId: slot.id,
      );
      // Appointment was created even if a newer request superseded this one.
      if (!_isRequestStillActive(requestId)) return true;
      emit(state.copyWith(pendingBookingSlot: null));
      await _loadSelectedAvailabilityBody(requestId);
      // Appointment was created even if reload was superseded mid-flight.
      if (!_isRequestStillActive(requestId)) return true;
      await _loadAppointmentsBody(requestId);
      if (!_isRequestStillActive(requestId)) return true;
      emit(state.copyWith(isBusy: false, clearErrorMessage: true));
      return true;
    } on Object catch (e, st) {
      _handleOperationError(
        requestId,
        e,
        st,
        'ClientBookingCubit.createAppointmentFromSlot',
      );
      return false;
    }
  }

  Future<void> cancelAppointment(String appointmentId) async {
    if (appointmentId.trim().isEmpty) {
      _operationGuard.invalidate();
      emit(state.copyWith(isBusy: false));
      return;
    }
    final requestId = _operationGuard.next();
    emit(state.copyWith(isBusy: true, clearErrorMessage: true));
    try {
      await _appointments.cancelAppointment(
        appointmentId: appointmentId,
        reason: 'Cancelled in demo',
      );
      // Cancellation persisted even if a newer request superseded this one.
      if (!_isRequestStillActive(requestId)) return;
      await _loadTherapistsBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      await _loadSelectedAvailabilityBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      await _loadAppointmentsBody(requestId);
      if (!_isRequestStillActive(requestId)) return;
      emit(state.copyWith(isBusy: false, clearErrorMessage: true));
    } on Object catch (e, st) {
      _handleOperationError(
        requestId,
        e,
        st,
        'ClientBookingCubit.cancelAppointment',
      );
    }
  }
}
