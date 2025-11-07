import 'dart:io';
import 'package:hospital/data/repositories/appointment_repository.dart';
import 'package:hospital/data/repositories/doctor_repository.dart';
import 'package:hospital/data/repositories/medical_record_repository.dart';
import 'package:hospital/data/repositories/patient_repository.dart';
import '../domain/entities/appointment.dart';
import '../domain/entities/medical_record.dart';
import '../domain/services/appointment_service.dart'; 

class AppointmentConsole {
  final AppointmentRepository appointmentRepo;
  final DoctorRepository doctorRepo;
  final PatientRepository patientRepo;
  late final Appointmentservice appointmentService;
  final MedicalRecordRepository medicalRecordRepo;

  AppointmentConsole({
    required this.appointmentRepo,
    required this.doctorRepo,
    required this.patientRepo,
    required this.medicalRecordRepo,
  }){
    appointmentService = Appointmentservice(
      appointmentRepo: appointmentRepo,
      doctorRepo: doctorRepo,
      patientRepo: patientRepo, medicalRepo: medicalRecordRepo,
    );
  }

  void start() {
    while (true) {
      print('\n--- Appointment Management ---');
      print('1. List all appointments');
      print('2. View appointment by ID');
      print('3. List appointments by doctor ID');
      print('4. List appointments by patient ID');
      print('5. Book a new appointment');
      print('6. Update appointment by id');
      print('7. Delete appointment by id');
      print('8. Add medical record by id');
      print('9. Exit');
      stdout.write('Choose an option: ');
      final choice = stdin.readLineSync();

      switch (choice) {
        case '1':
          _listAllAppointments();
          break;
        case '2':
          _viewAppointmentById();
          break;
        case '3':
          _listAppointmentsByDoctorId();
          break;
        case '4':
          _listAppointmentsByPatientId();
          break;
        case '5':
          _bookAppointment();
          break;
        case '6':
          _updateAppointment();
          break;
        case '7':
          _deleteAppointment();
          break;
        case '8': 
          _addMedicalRecord();
        case '9':
          print('Exiting...');
          return;
        default:
          print('Invalid choice, try again.');
      }
    }
  }

  void _listAllAppointments() {
    final appointments = appointmentRepo.getAllAppointment();
    if (appointments.isEmpty) {
      print('No appointments found.');
      return;
    }

    for (var a in appointments) {
      _printAppointmentInfo(a);
    }
  }

  void _viewAppointmentById() {
    stdout.write('Enter appointment ID: ');
    final id = stdin.readLineSync() ?? '';
    try {
      final appointment = appointmentRepo.getAppointmentById(id);
      _printAppointmentInfo(appointment);
    } catch (e) {
      print('Error: $e');
    }
  }

  void _listAppointmentsByDoctorId() {
    stdout.write('Enter doctor ID: ');
    final doctorId = stdin.readLineSync() ?? '';
    final appointments = appointmentRepo.getAllAppointmentByDoctorId(doctorId);
    if (appointments.isEmpty) {
      print('No appointments found for doctor ID $doctorId.');
      return;
    }
    for (var a in appointments) {
      _printAppointmentInfo(a);
    }
  }

  void _listAppointmentsByPatientId() {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';
    final appointments = appointmentRepo.getAllAppointmentByPatientId(patientId);
    if (appointments.isEmpty) {
      print('No appointments found for patient ID $patientId.');
      return;
    }
    for (var a in appointments) {
      _printAppointmentInfo(a);
    }
  }

  void _bookAppointment() {
    stdout.write('Enter patient ID: ');
    final patientId = stdin.readLineSync() ?? '';

    stdout.write('Enter doctor ID: ');
    final doctorId = stdin.readLineSync() ?? '';

    stdout.write('Enter appointment date (YYYY-MM-DD HH:MM): ');
    final dateInput = stdin.readLineSync() ?? '';

    // Simple regex to enforce hours and minutes
    final regex = RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}$');
    if (!regex.hasMatch(dateInput)) {
      print('Invalid format. Please enter both date and time (YYYY-MM-DD HH:MM).');
      return;
    }
    final appointmentDate = DateTime.tryParse(dateInput);
    if (appointmentDate == null) {
      print('Invalid date format.');
      return;
    }

    stdout.write('Enter reason: ');
    final reason = stdin.readLineSync()?.trim() ?? '';

    try {
      appointmentService.bookAnAppointment(patientId, doctorId, appointmentDate, reason);
      print('Appointment booked successfully!');
    } catch (e) {
      print('Error: $e');
    }
  }

  void _addMedicalRecord() {
  stdout.write('Enter appointment ID: ');
  final appointmentId = stdin.readLineSync()?.trim() ?? '';

  // Check if appointment exists
  Appointment appointment;
  try {
    appointment = appointmentRepo.getAppointmentById(appointmentId);
  } catch (e) {
    print('Error: Appointment with ID "$appointmentId" does not exist.');
    return;
  }

  // Medical record date
  stdout.write('Enter medical record date (YYYY-MM-DD): ');
  final dateInput = stdin.readLineSync()?.trim() ?? '';
  final date = DateTime.tryParse(dateInput);
  if (date == null) {
    print('Invalid date format.');
    return;
  }

  // Diagnosis and treatment
  stdout.write('Enter diagnosis: ');
  final diagnosis = stdin.readLineSync()?.trim() ?? '';

  stdout.write('Enter treatment: ');
  final treatment = stdin.readLineSync()?.trim() ?? '';

  // Medicines
  stdout.write('Enter medicines (comma separated, optional): ');
  final medicinesInput = stdin.readLineSync()?.trim() ?? '';
  final medicines = medicinesInput.isEmpty
      ? <String>[]
      : medicinesInput.split(',').map((m) => m.trim()).toList();

  // Notes (optional)
  stdout.write('Enter notes (optional): ');
  final notes = stdin.readLineSync()?.trim();

  // Create medical record
  final medicalRecord = MedicalRecord(
    date: date,
    diagnosis: diagnosis,
    treatment: treatment,
    medicines: medicines,
    notes: notes?.isEmpty == true ? null : notes,
  );

  try {
    appointmentService.addMedicalRecordToAnAppointment(appointmentId, medicalRecord);
    print('Medical record added successfully to appointment ${appointment.appointmentId}!');
  } catch (e) {
    print('Error: $e');
  }
}

  void _updateAppointment() {
    stdout.write('Enter appointment ID to update: ');
    final id = stdin.readLineSync() ?? '';

    try {
      final appointment = appointmentRepo.getAppointmentById(id);

      stdout.write('Enter new reason (leave empty to keep current): ');
      final newReason = stdin.readLineSync() ?? '';

      stdout.write('Enter new appointment date (YYYY-MM-DD HH:MM, leave empty to keep current): ');
      final newDateInput = stdin.readLineSync() ?? '';
      DateTime? newDate;
      if (newDateInput.trim().isNotEmpty) {
        newDate = DateTime.tryParse(newDateInput);
        if (newDate == null) print('Invalid date. Skipping update.');
      }

      print('\nSelect new status (leave empty to keep current):');
        for (var i = 0; i < AppointmentStatus.values.length; i++) {
          print('${i + 1}. ${AppointmentStatus.values[i].name}');
        }

        stdout.write('Enter status number: ');
        final statusInput = stdin.readLineSync()?.trim() ?? '';

        AppointmentStatus? newStatus;
        if (statusInput.isNotEmpty) {
          final statusIndex = int.tryParse(statusInput);
          if (statusIndex != null && statusIndex >= 1 && statusIndex <= AppointmentStatus.values.length) {
            newStatus = AppointmentStatus.values[statusIndex - 1];
          } else {
            print('Invalid status selection. Skipping update.');
          }
        }

      appointmentRepo.updateAppointmentById(
        id,
        appointmentDate: newDate,
        reason: newReason.trim().isEmpty ? null : newReason,
        status: newStatus,
      );

      print('Appointment updated successfully!');
      _printAppointmentInfo(appointmentRepo.getAppointmentById(id));
    } catch (e) {
      print('Error: $e');
    }
  }

  void _deleteAppointment() {
    stdout.write('Enter appointment ID to delete: ');
    final id = stdin.readLineSync() ?? '';
    try {
      final appointment = appointmentRepo.getAppointmentById(id);

      // Example business rule: cannot delete completed appointment
      if (appointment.status == AppointmentStatus.completed && appointment.medicalRecordId != null) {
        print('Cannot delete completed appointment with medical records.');
        return;
      }

      stdout.write('Are you sure you want to delete this appointment? (yes/no): ');
      final decision = stdin.readLineSync() ?? '';
      if (decision.trim().toLowerCase() == 'yes') {
        appointmentService.deleteAppointmentById(id);
        print('Appointment deleted successfully!');
      } else {
        print('Deletion cancelled.');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  void _printAppointmentInfo(Appointment a) {
    final doctor = doctorRepo.getDoctorById(a.doctorId);
    final patient = patientRepo.getPatientById(a.patientId);
    MedicalRecord? medicalRecord;
    if(a.medicalRecordId != null){
      medicalRecord = medicalRecordRepo.getMedicalRecordById(a.medicalRecordId!);
    }

    print('\n=== Appointment Details ===');
    print('${'Appointment ID'.padRight(20)}: ${a.appointmentId}');
    print('${'Patient Name'.padRight(20)}: ${patient.fullName}');
    print('${'Doctor Name'.padRight(20)}: ${doctor.fullName}');
    print('${'Appointment Date'.padRight(20)}: ${a.appointmentDate.toIso8601String().substring(0,16).replaceFirst('T', ' ')}');
    print('${'Reason'.padRight(20)}: ${a.reason}');
    print('${'Status'.padRight(20)}: ${a.status.name}');
      if (medicalRecord != null) {
      print('\n--- Medical Record ---');
      print('${'Diagnosis'.padRight(20)}: ${medicalRecord.diagnosis}');
      print('${'Treatment'.padRight(20)}: ${medicalRecord.treatment}');
      print('${'Medicines'.padRight(20)}: ${medicalRecord.medicines.join(", ")}');
      print('${'Notes'.padRight(20)}: ${medicalRecord.notes}');
      print('----------------------------');
    }
    print('============================\n');
  }

}
