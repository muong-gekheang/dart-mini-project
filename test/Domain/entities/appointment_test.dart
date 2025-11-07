import 'dart:io';
import 'package:test/test.dart';
import 'package:hospital/domain/entities/appointment.dart';
import 'package:hospital/data/repositories/appointment_repository.dart';

void main() {
  group('AppointmentRepository Tests', () {
    const testFilePath = 'test_appointment.json';
    
    late AppointmentRepository repo;

    setUp(() {
      // Ensure a fresh file before each test
      final file = File(testFilePath);
      if(file.existsSync()) file.deleteSync();
      file.writeAsStringSync('[]'); 
      repo = AppointmentRepository(filePath: testFilePath);
    });

    tearDown(() {
      // Clean up after each test
      final file = File(testFilePath);
      if(file.existsSync()) file.deleteSync();
    });

    test('Add and fetch appointment', () {
      final appointment = Appointment(
        patientId: 'P1',
        doctorId: 'D1',
        appointmentDate: DateTime(2025, 11, 6, 10, 0),
        reason: 'Routine check-up',
      );

      repo.addAppointment(appointment);

      final allAppointments = repo.getAllAppointment();
      expect(allAppointments.length, 1);
      expect(allAppointments.first.patientId, 'P1');
      expect(allAppointments.first.doctorId, 'D1');
      expect(allAppointments.first.reason, 'Routine check-up');
      expect(allAppointments.first.status, AppointmentStatus.scheduled);
    });

    test('Get appointment by ID', () {
      final appointment = Appointment(
        patientId: 'P2',
        doctorId: 'D3',
        appointmentDate: DateTime(2025, 11, 7, 9, 0),
        reason: 'Consultation',
      );
      repo.addAppointment(appointment);

      final fetched = repo.getAppointmentById(appointment.appointmentId);
      expect(fetched.appointmentId, appointment.appointmentId);

      expect(
        () => repo.getAppointmentById('invalid_id'),
        throwsA(isA<Exception>()),
      );
    });

    test('Get all appointments by doctor ID', () {
      final appointment1 = Appointment(
        patientId: 'P3',
        doctorId: 'D5',
        appointmentDate: DateTime(2025, 11, 8, 11, 0),
        reason: 'Follow-up',
        
      );
      final appointment2 = Appointment(
        patientId: 'P4',
        doctorId: 'D5',
        appointmentDate: DateTime(2025, 11, 9, 14, 0),
        reason: 'Check-up',
        
      );
      repo.addAppointment(appointment1);
      repo.addAppointment(appointment2);

      final doctorAppointments = repo.getAllAppointmentByDoctorId('D5');
      expect(doctorAppointments.length, 2);
    });

    test('Get all appointments by patient ID', () {
      final appointment1 = Appointment(
        patientId: 'P6',
        doctorId: 'D7',
        appointmentDate: DateTime(2025, 11, 10, 13, 0),
        reason: 'Vaccination',
        
      );
      final appointment2 = Appointment(
        patientId: 'P6',
        doctorId: 'D8',
        appointmentDate: DateTime(2025, 11, 11, 15, 0),
        reason: 'Follow-up',
        
      );
      repo.addAppointment(appointment1);
      repo.addAppointment(appointment2);

      final patientAppointments = repo.getAllAppointmentByPatientId('P6');
      expect(patientAppointments.length, 2);
    });

    test('Delete appointment by ID', () {
      final appointment = Appointment(
        patientId: 'P9',
        doctorId: 'D10',
        appointmentDate: DateTime(2025, 11, 12, 16, 0),
        reason: 'Consultation',
        
      );
      repo.addAppointment(appointment);

      repo.deleteAppoinmentById(appointment.appointmentId);

      final allAppointments = repo.getAllAppointment();
      expect(allAppointments.isEmpty, true);

      expect(
        () => repo.deleteAppoinmentById('invalid_id'),
        throwsA(isA<Exception>()),
      );
    });

    test('Update appointment by ID', () {
      final appointment = Appointment(
        patientId: 'P11',
        doctorId: 'D12',
        appointmentDate: DateTime(2025, 11, 13, 10, 0),
        reason: 'Routine check',
        
      );
      repo.addAppointment(appointment);

      repo.updateAppointmentById(
        appointment.appointmentId,
        patientId: 'P99',
        doctorId: 'D99',
        reason: 'Updated reason',
        appointmentDate: DateTime(2025, 11, 14, 12, 0),
        status: AppointmentStatus.completed,
      );

      final updated = repo.getAppointmentById(appointment.appointmentId);
      expect(updated.patientId, 'P99');
      expect(updated.doctorId, 'D99');
      expect(updated.reason, 'Updated reason');
      expect(updated.appointmentDate, DateTime(2025, 11, 14, 12, 0));
      expect(updated.status, AppointmentStatus.completed);

      expect(
        () => repo.updateAppointmentById('invalid_id', reason: 'fail'),
        throwsA(isA<Exception>()),
      );
    });
  });
}
