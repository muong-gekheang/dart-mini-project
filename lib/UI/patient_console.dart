import 'dart:io';
import '../domain/entities/patient.dart';
import '../data/repositories/patient_repository.dart';
class PatientConsole {
  PatientRepository patientRepo;
  
  PatientConsole({required this.patientRepo});

  void start() {
    while (true) {
      print('\n--- Patient Management ---');
      print('1. List all patients');
      print('2. List patient by patient id');
      print('3. Search patient by name');
      print('4. Add a new patient');
      print('5. Delete patient by id');
      print('6. Update patient by id');
      print('7. Exit');
      stdout.write('Choose an option: ');
      final choice = stdin.readLineSync();

      switch (choice) {
        case '1':
          _listPatients();
          break;
        case '2':
          _listPatientById();
          break;
        case '3':
          _searchPatientByName();
        case '4':
          _addPatient();
          break;
        case '5':
          _deletePatientById();
          break;
        case '6':
          _updatePatientById();
          break;
        case '7':
          print('Exiting...');
          return;
        default:  
          print('Invalid choice, try again.');
      }
    }
  }

  void _listPatients() {
    final patients = patientRepo.getAllPatient();
    if (patients.isEmpty) {
      print('No patients found.');
      return;
    }

    print('\n--- Patients ---');
    for (var p in patients) {
      _printPatientDetails(p);
    }

  }

  void _listPatientById() {
    stdout.write('Enter the patient ID: ');
    final patientId = stdin.readLineSync();
    try {
      if(patientId != null){
        final patient = patientRepo.getPatientById(patientId);
        _printPatientDetails(patient);
      }
    } catch (e) {
      print('No patient found.');
    }
  }

  void _searchPatientByName(){
    stdout.write("Enter the patient name: ");
    final patientName = stdin.readLineSync() ?? '';

    final patients = patientRepo.searchPatientByName(patientName);

    if(patients.isNotEmpty){
      print('\n--- Patients ---');
      for (var p in patients) {
        _printPatientDetails(p);
      }
    }
    
  }
  void _addPatient() {
    stdout.write('Enter full name: ');
    final name = stdin.readLineSync() ?? '';

    stdout.write('Enter date of birth (yyyy-mm-dd): ');
    final dobInput = stdin.readLineSync() ?? '';
    final dob = DateTime.tryParse(dobInput);
    if (dob == null) {
      print('Invalid date format.');
      return;
    }

    print('\nSelect gender:');
    for (var i = 0; i < Gender.values.length; i++) {
      print('${i + 1}. ${Gender.values[i].name}');
    }
    stdout.write('Enter gender number: ');
    final genderIndex = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
    if (genderIndex < 1 || genderIndex > Gender.values.length) {
      print('Invalid gender selection.');
      return;
    }
    final gender = Gender.values[genderIndex - 1];

    stdout.write('Enter phone number: ');
    final phone = stdin.readLineSync() ?? '';

    final patient = Patient(
        fullName: name, dateOfBirth: dob, gender: gender, phoneNumber: phone);

    try {
      patientRepo.addPatient(patient);
      print('Patient added successfully!');
    } catch (e) {
      print('Error: $e');
    }
  }

  void _deletePatientById() {
    stdout.write("Enter the patient ID: ");
    final String patientId = stdin.readLineSync() ?? '';

    try {
      final patient = patientRepo.getPatientById(patientId);

      _printPatientDetails(patient);

      stdout.write("Are you sure you want to delete this? (yes/no): ");
      final String decision = stdin.readLineSync() ?? '';

      if (decision.toLowerCase() == 'yes') {
        patientRepo.deletePatientById(patientId);
        print('Patient deleted successfully.');
      } else {
        print('Deletion cancelled.');
      }

    } catch (e) {
      print('Error: $e');
    }
  }

  void _updatePatientById() {
  stdout.write("Enter the patient ID to update: ");
  final String patientId = stdin.readLineSync() ?? '';

  try {
    final patient = patientRepo.getPatientById(patientId);

    print('\n--- Current Patient Info ---');
    _printPatientDetails(patient);

    stdout.write("Enter new full name (leave blank to keep current): ");
    final String newName = stdin.readLineSync() ?? '';
    
    stdout.write("Enter new date of birth (yyyy-mm-dd, leave blank to keep current): ");
    final String dobInput = stdin.readLineSync() ?? '';
    DateTime? newDob;
    if (dobInput.trim().isNotEmpty) {
      newDob = DateTime.tryParse(dobInput);
      if (newDob == null) {
        print('Invalid date format. Update cancelled.');
        return;
      }
    }

    print('\nSelect new gender (leave blank to keep current):');
    for (var i = 0; i < Gender.values.length; i++) {
      print('${i + 1}. ${Gender.values[i].name}');
    }
    stdout.write('Enter gender number or leave blank: ');
    final genderInput = stdin.readLineSync() ?? '';
    Gender? newGender;
    if (genderInput.trim().isNotEmpty) {
      final genderIndex = int.tryParse(genderInput) ?? -1;
      if (genderIndex < 1 || genderIndex > Gender.values.length) {
        print('Invalid gender selection. Update cancelled.');
        return;
      }
      newGender = Gender.values[genderIndex - 1];
    }

    stdout.write("Enter new phone number (leave blank to keep current): ");
    final String newPhone = stdin.readLineSync() ?? '';

    patientRepo.updatePatientById(
      patientId,
      fullName: newName,
      dateOfBirth: newDob,
      gender: newGender,
      phoneNUmber: newPhone,
    );

    print('\nPatient updated successfully!');
    print('-----------------------------');

    final updatedPatient = patientRepo.getPatientById(patientId);
    print('Updated Info:');
    _printPatientDetails(updatedPatient);

  } catch (e) {
    print('Error: $e');
    }
  }

  void _printPatientDetails(Patient patient) {
    print('Patient ID    : ${patient.patientId}');
    print('Full Name     : ${patient.fullName}');
    print('Gender        : ${patient.gender.name}');
    print('Date of Birth : ${patient.dateOfBirth.toIso8601String().substring(0, 10)}');
    print('Age           : ${patient.calculateAge()}');
    print('Phone Number  : ${patient.phoneNumber}');
    print('-----------------------------');
  }

}