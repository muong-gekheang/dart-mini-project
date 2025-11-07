import 'dart:io';
import 'package:hospital/UI/patient_console.dart';
import 'package:hospital/UI/doctor_console.dart';
import 'package:hospital/UI/appointment_console.dart';
import 'package:hospital/data/repositories/medical_record_repository.dart';

import 'package:hospital/data/repositories/patient_repository.dart';
import 'package:hospital/data/repositories/doctor_repository.dart';
import 'package:hospital/data/repositories/appointment_repository.dart';
void main(){
  final patientRepo = PatientRepository(filePath: 'lib/data/json/patient.json');
  final doctorRepo = DoctorRepository(filePath: 'lib/data/json/doctor.json');
  final appointmentRepo = AppointmentRepository(filePath: 'lib/data/json/appointment.json');
  final medicalRecordRepo = MedicalRecordRepository(filePath: 'lib/data/json/medical_record.json');

  final patientConsole = PatientConsole(patientRepo: patientRepo);
  final doctorConsole = DoctorConsole(doctorRepo: doctorRepo);
  final appointmentConsole = AppointmentConsole(appointmentRepo: appointmentRepo, doctorRepo: doctorRepo, patientRepo: patientRepo, medicalRecordRepo: medicalRecordRepo);

    while (true) {
    print('\n===== Hospital Management System =====');
    print('1. Doctor Management');
    print('2. Patient Management');
    print('3. Appointment Management');
    print('4. Exit');
    stdout.write('Choose an option: ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        doctorConsole.start();
        break;
      case '2':
        patientConsole.start();
        break;
      case '3':
        appointmentConsole.start();
        break;
      case '4':
        print('Exiting the system...');
        return;
      default:
        print('Invalid choice, please try again.');
    }
  }
}

