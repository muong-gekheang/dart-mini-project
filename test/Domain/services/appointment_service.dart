import 'package:hospital/domain/entities/doctor.dart' as doc;
import 'package:hospital/domain/entities/patient.dart' as pat;
import 'package:hospital/domain/services/appointment_service.dart';
import 'package:mockito/annotations.dart';
import 'package:hospital/data/repositories/appointment_repository.dart';
import 'package:hospital/data/repositories/doctor_repository.dart';
import 'package:hospital/data/repositories/medical_record_repository.dart';
import 'package:hospital/data/repositories/patient_repository.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';
import 'appointment_service.mocks.dart';

@GenerateMocks([
  AppointmentRepository,
  DoctorRepository,
  MedicalRecordRepository,
  PatientRepository,
])
void main() {
  late Appointmentservice service;
  late MockAppointmentRepository mockAppointmentRepo;
  late MockMedicalRecordRepository mockMedicalRepo;
  late MockDoctorRepository mockDoctorRepo;
  late MockPatientRepository mockPatientRepo;

  setUp(() {
  mockAppointmentRepo = MockAppointmentRepository();
  mockMedicalRepo = MockMedicalRecordRepository();
  mockDoctorRepo = MockDoctorRepository();
  mockPatientRepo = MockPatientRepository();

  service = Appointmentservice(
    appointmentRepo: mockAppointmentRepo,
    medicalRepo: mockMedicalRepo,
    doctorRepo: mockDoctorRepo,
    patientRepo: mockPatientRepo,
  );
});
  group('bookAnAppointment', () {
    test('should add appointment when valid', () {
      // Arrange
      final doctor = doc.Doctor(
        fullName: 'Josh Smith',
        department: doc.Department.general,
        gender: doc.Gender.male,
        dateOfBirth: DateTime(1980),
        startWorkingDate: DateTime(2020),
        phoneNumber: '0123456789',
        email: 'josh.smith@cityhospital.com',
        licenseNumber: 'LTC-1102',
        specialization: doc.Specialization.generalMedicine,
        previousExperience: 2,
      );

      final patient = pat.Patient(
        fullName: 'John Doe',
        dateOfBirth: DateTime(2000),
        gender: pat.Gender.male,
        phoneNumber: '0123456789',
      );

      when(mockDoctorRepo.getDoctorById('D1')).thenReturn(doctor);
      when(mockPatientRepo.getPatientById('P1')).thenReturn(patient);
      when(mockAppointmentRepo.getAllAppointment()).thenReturn([]);

      final futureDate = DateTime.now().add(Duration(days: 1));

      // Act
      service.bookAnAppointment('P1', 'D1', futureDate, 'Checkup');

      // Assert
      verify(mockAppointmentRepo.addAppointment(any)).called(1);
    });

    test('should throw if appointment date is in the past', () {
      when(mockDoctorRepo.getDoctorById('D1')).thenReturn(
        doc.Doctor(
          fullName: 'Josh Smith',
          department: doc.Department.general,
          gender: doc.Gender.male,
          dateOfBirth: DateTime(1980),
          startWorkingDate: DateTime(2020),
          phoneNumber: '0123456789',
          email: 'josh.smith@cityhospital.com',
          licenseNumber: 'LTC-1102',
          specialization: doc.Specialization.generalMedicine,
          previousExperience: 2,
        ),
      );
      when(mockPatientRepo.getPatientById('P1')).thenReturn(
        pat.Patient(
          fullName: 'Lyna Jess',
          dateOfBirth: DateTime(2000),
          gender: pat.Gender.female,
          phoneNumber: '0123456789',
        ),
      );
      when(mockAppointmentRepo.getAllAppointment()).thenReturn([]);

      final pastDate = DateTime.now().subtract(Duration(days: 1));

      expect(
        () => service.bookAnAppointment('P1', 'D1', pastDate, 'Checkup'),
        throwsException,
      );
    });
  });
}
