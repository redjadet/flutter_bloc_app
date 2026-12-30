import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/appointment_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/audit_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapist_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapy_admin_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/admin_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/client_booking_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'ClientBookingCubit.loadTherapists clears busy and surfaces error',
    () async {
      final cubit = ClientBookingCubit(
        therapists: _ThrowingTherapistRepository(),
        appointments: _NoopAppointmentRepository(),
      );
      addTearDown(cubit.close);

      await cubit.loadTherapists();

      expect(cubit.state.isBusy, isFalse);
      expect(cubit.state.errorMessage, isNotNull);
    },
  );

  test('ClientBookingCubit handles a disconnected therapy backend', () async {
    final cubit = ClientBookingCubit(
      therapists: _ThrowingTherapistRepository(
        const ConnectedTherapyFailure('upstream_unavailable'),
      ),
      appointments: _NoopAppointmentRepository(),
    );
    addTearDown(cubit.close);

    await cubit.refresh();

    expect(cubit.state.isBusy, isFalse);
    expect(cubit.state.errorMessage, contains('upstream_unavailable'));
  });

  test(
    'ClientBookingCubit.createAppointmentFromSlot returns false on failure',
    () async {
      final cubit = ClientBookingCubit(
        therapists: _NoopTherapistRepository(),
        appointments: _ThrowingAppointmentRepository(),
      );
      addTearDown(cubit.close);

      final booked = await cubit.createAppointmentFromSlot(
        AvailabilitySlot(
          id: 'slot-1',
          therapistId: 't_1',
          startAt: DateTime.utc(2026, 4, 22, 10),
          endAt: DateTime.utc(2026, 4, 22, 11),
          status: AvailabilitySlotStatus.available,
        ),
      );

      expect(booked, isFalse);
      expect(cubit.state.isBusy, isFalse);
      expect(cubit.state.errorMessage, isNotNull);
    },
  );

  test('AdminCubit.refresh clears busy and surfaces error', () async {
    final cubit = AdminCubit(
      admin: _ThrowingAdminRepository(),
      audit: _ThrowingAuditRepository(),
    );
    addTearDown(cubit.close);

    await cubit.refresh();

    expect(cubit.state.isBusy, isFalse);
    expect(cubit.state.errorMessage, isNotNull);
  });
}

class _ThrowingTherapistRepository implements TherapistRepository {
  _ThrowingTherapistRepository([this.failure]);

  final Object? failure;

  @override
  Future<TherapistProfile> getTherapist({required String therapistId}) {
    throw UnimplementedError();
  }

  @override
  Future<List<AvailabilitySlot>> listAvailability({
    required String therapistId,
    required DateTime date,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<List<TherapistProfile>> listTherapists({
    String? query,
    String? specialty,
    String? language,
  }) async {
    throw failure ?? StateError('boom');
  }
}

class _NoopTherapistRepository implements TherapistRepository {
  @override
  Future<TherapistProfile> getTherapist({required String therapistId}) {
    throw UnimplementedError();
  }

  @override
  Future<List<AvailabilitySlot>> listAvailability({
    required String therapistId,
    required DateTime date,
  }) async => <AvailabilitySlot>[];

  @override
  Future<List<TherapistProfile>> listTherapists({
    String? query,
    String? specialty,
    String? language,
  }) async => <TherapistProfile>[];
}

class _ThrowingAppointmentRepository implements AppointmentRepository {
  @override
  Future<Appointment> cancelAppointment({
    required String appointmentId,
    required String reason,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<Appointment> createAppointment({
    required String therapistId,
    required DateTime startAt,
    required DateTime endAt,
    String? slotId,
  }) async {
    throw StateError('boom');
  }

  @override
  Future<List<Appointment>> listAppointmentsForCurrentRole() async =>
      <Appointment>[];
}

class _NoopAppointmentRepository implements AppointmentRepository {
  @override
  Future<Appointment> cancelAppointment({
    required String appointmentId,
    required String reason,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<Appointment> createAppointment({
    required String therapistId,
    required DateTime startAt,
    required DateTime endAt,
    String? slotId,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<List<Appointment>> listAppointmentsForCurrentRole() async =>
      <Appointment>[];
}

class _ThrowingAdminRepository implements TherapyAdminRepository {
  @override
  Future<TherapistProfile> approveTherapist({required String therapistId}) {
    throw UnimplementedError();
  }

  @override
  Future<List<TherapistProfile>> listPendingTherapists() async {
    throw StateError('boom');
  }
}

class _ThrowingAuditRepository implements AuditRepository {
  @override
  Future<List<AuditEvent>> listEvents() async {
    throw StateError('boom');
  }
}
