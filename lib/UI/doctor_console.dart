import 'package:hospital/data/repositories/doctor_repository.dart';
import 'dart:io';
import '../domain/entities/doctor.dart';

class DoctorConsole {
  final DoctorRepository doctorRepo;

  DoctorConsole({required this.doctorRepo});

  void start() {
    while (true) {
      print('\n--- Doctor Management ---');
      print('1. List all doctors');
      print('2. List doctor by doctor id');
      print('3. Search doctor by name');
      print('4. Add a new doctor');
      print('5. Delete doctor by id');
      print('6. Update doctor by id');
      print('7. Exit');
      stdout.write('Choose an option: ');
      final choice = stdin.readLineSync();

      switch (choice) {
        case '1':
          _listDoctors();
          break;
        case '2':
          _listDoctorById();
          break;
        case '3':
          _searchDoctorByName();
          break;
        case '4':
          _addDoctor();
          break;
        case '5':
          _deleteDoctorById();
          break;
        case '6':
          _updateDoctorById();
          break;
        case '7':
          print('Exiting...');
          return;
        default:
          print('Invalid choice, try again.');
      }
    }
  }

  void _listDoctors() {
    final doctors = doctorRepo.getAllDoctors();
    if (doctors.isEmpty) {
      print('No doctors found.');
      return;
    }

    print('\n--- Doctors ---');
    for (var d in doctors) {
      _printDoctorDetails(d);
    }

  }

  void _listDoctorById() {
    stdout.write('Enter the doctor ID: ');
    final doctorId = stdin.readLineSync();

    try {
      if (doctorId != null) {
        final doctor = doctorRepo.getDoctorById(doctorId);
        _printDoctorDetails(doctor);
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  void _searchDoctorByName() {
    stdout.write("Enter the doctor name: ");
    final doctorName = stdin.readLineSync() ?? '';

    final doctors = doctorRepo.searchDoctorByName(doctorName);

    if (doctors.isNotEmpty) {
      print('\n--- Doctors ---');
      for (var d in doctors) {
        _printDoctorDetails(d);
      }
    } else {
      print('No doctors found with the name "$doctorName".');
    }
  }

  void _addDoctor() {
  stdout.write('Enter full name: ');
  final fullName = stdin.readLineSync()?.trim() ?? '';

  print('\nSelect department:');
  for (var i = 0; i < Department.values.length; i++) {
    print('${i + 1}. ${Department.values[i].name}');
  }
  stdout.write('Enter department number: ');
  final deptIndex = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
  if (deptIndex < 1 || deptIndex > Department.values.length) {
    print('Invalid department selection.');
    return;
  }
  final department = Department.values[deptIndex - 1];

  print('\nSelect specialization:');
  for (var i = 0; i < Specialization.values.length; i++) {
    print('${i + 1}. ${Specialization.values[i].name}');
  }
  stdout.write('Enter specialization number: ');
  final specIndex = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
  if (specIndex < 1 || specIndex > Specialization.values.length) {
    print('Invalid specialization selection.');
    return;
  }
  final specialization = Specialization.values[specIndex - 1];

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

  stdout.write('\nEnter date of birth (YYYY-MM-DD): ');
  final dobInput = stdin.readLineSync() ?? '';
  final dateOfBirth = DateTime.tryParse(dobInput);
  if (dateOfBirth == null) {
    print('Invalid date format.');
    return;
  }

  final today = DateTime.now();
  int age = today.year - dateOfBirth.year;
  if (today.month < dateOfBirth.month ||
      (today.month == dateOfBirth.month && today.day < dateOfBirth.day)) {
    age--;
  }

  if (age < 23 || age > 70) {
    print('Invalid age. Age must be between 23 and 70 years old.');
    return;
  }

  stdout.write('Enter start working date (YYYY-MM-DD): ');
  final startDateInput = stdin.readLineSync() ?? '';
  final startWorkingDate = DateTime.tryParse(startDateInput);
  if (startWorkingDate == null) {
    print('Invalid date format.');
    return;
  }
  int startAge = startWorkingDate.year - dateOfBirth.year;
  if (startWorkingDate.month < dateOfBirth.month ||
      (startWorkingDate.month == dateOfBirth.month &&
          startWorkingDate.day < dateOfBirth.day)) {
    startAge--;
  }

  if (startAge < 23) {
    print('Invalid start date. The doctor must be at least 23 years old to start working.');
    return;
  }
  
  stdout.write('Enter phone number: ');
  final phoneNumber = stdin.readLineSync()?.trim() ?? '';

  stdout.write('Enter email: ');
  final email = stdin.readLineSync()?.trim() ?? '';

  stdout.write('Enter license number: ');
  final licenseNumber = stdin.readLineSync()?.trim() ?? '';

  stdout.write('Enter previous experience (in years): ');
  final prevExp = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  try {
    final doctor = Doctor(
      fullName: fullName,
      department: department,
      gender: gender,
      dateOfBirth: dateOfBirth,
      startWorkingDate: startWorkingDate,
      phoneNumber: phoneNumber,
      email: email,
      licenseNumber: licenseNumber,
      specialization: specialization,
      previousExperience: prevExp,
    );

    doctorRepo.addDoctor(doctor);
    print('\n Doctor added successfully!');
  } catch (e) {
    print('\n Error: $e');
  }
}


  void _deleteDoctorById() {
    stdout.write("Enter the doctor ID: ");
    final String doctorId = stdin.readLineSync() ?? '';

    try {
      final doctor = doctorRepo.getDoctorById(doctorId);

      _printDoctorDetails(doctor);

      stdout.write("Are you sure you want to delete this doctor? (yes/no): ");
      final String decision = stdin.readLineSync() ?? '';

      if (decision.trim().toLowerCase() == 'yes') {
        doctorRepo.deleteDoctorById(doctorId);
        print('Doctor deleted successfully.');
      } else {
        print('Deletion cancelled.');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  void _updateDoctorById() {
  stdout.write("Enter the doctor ID to update: ");
  final doctorId = stdin.readLineSync() ?? ''; // ?. null aware operator, trim will be executed if the readline is not null

  try {
    // Get the doctor by ID
    final doctor = doctorRepo.getDoctorById(doctorId);

    print('\n--- Current Doctor Info ---');
    _printDoctorDetails(doctor);

    // Full Name
    stdout.write("Enter new full name (leave empty to keep current): ");
    final newName = stdin.readLineSync() ?? '';

    // Department
    print('\nSelect new department (leave empty to keep current):');
    for (var i = 0; i < Department.values.length; i++) {
      print('${i + 1}. ${Department.values[i].name}');
    }
    stdout.write('Enter department number: ');
    final deptInput = stdin.readLineSync() ?? '';
    Department? newDepartment;
    if (deptInput.trim().isNotEmpty) {
      final deptIndex = int.tryParse(deptInput);
      if (deptIndex != null && deptIndex >= 1 && deptIndex <= Department.values.length) {
        newDepartment = Department.values[deptIndex - 1];
      } else {
        print('Invalid department selection. Skipping.');
      }
    }

    // Specialization
    print('\nSelect new specialization (leave empty to keep current):');
    for (var i = 0; i < Specialization.values.length; i++) {
      print('${i + 1}. ${Specialization.values[i].name}');
    }
    stdout.write('Enter specialization number: ');
    final specInput = stdin.readLineSync() ?? '';
    Specialization? newSpecialization;
    if (specInput.trim().isNotEmpty) {
      final specIndex = int.tryParse(specInput);
      if (specIndex != null && specIndex >= 1 && specIndex <= Specialization.values.length) {
        newSpecialization = Specialization.values[specIndex - 1];
      } else {
        print('Invalid specialization selection. Skipping.');
      }
    }

    // Gender
    print('\nSelect new gender (leave empty to keep current):');
    for (var i = 0; i < Gender.values.length; i++) {
      print('${i + 1}. ${Gender.values[i].name}');
    }
    stdout.write('Enter gender number: ');
    final genderInput = stdin.readLineSync() ?? '';
    Gender? newGender;
    if (genderInput.trim().isNotEmpty) {
      final genderIndex = int.tryParse(genderInput);
      if (genderIndex != null && genderIndex >= 1 && genderIndex <= Gender.values.length) {
        newGender = Gender.values[genderIndex - 1];
      } else {
        print('Invalid gender selection. Skipping.');
      }
    }

    // Date of Birth
    stdout.write("Enter new date of birth (YYYY-MM-DD, leave empty to keep current): ");
    final dobInput = stdin.readLineSync() ?? '';
    DateTime? newDOB;
    if (dobInput.trim().isNotEmpty) {
      newDOB = DateTime.tryParse(dobInput);
      if (newDOB == null) print('Invalid date. Skipping DOB update.');
    }

    // Start Working Date
    stdout.write("Enter new start working date (YYYY-MM-DD, leave empty to keep current): ");
    final startDateInput = stdin.readLineSync() ?? '';
    DateTime? newStartDate;
    if (startDateInput.trim().isNotEmpty) {
      newStartDate = DateTime.tryParse(startDateInput);
      if (newStartDate == null) print('Invalid date. Skipping start working date update.');
    }

    // Phone
    stdout.write("Enter new phone number (leave empty to keep current): ");
    final newPhone = stdin.readLineSync() ?? '';

    // Email
    stdout.write("Enter new email (leave empty to keep current): ");
    final newEmail = stdin.readLineSync() ?? '';

    // License Number
    stdout.write("Enter new license number (leave empty to keep current): ");
    final newLicense = stdin.readLineSync() ?? '';

    // Previous Experience
    stdout.write("Enter new previous experience (years, leave empty to keep current): ");
    final prevExpInput = stdin.readLineSync() ?? '';
    int? newPrevExp;
    if (prevExpInput.trim().isNotEmpty) {
      newPrevExp = int.tryParse(prevExpInput);
      if (newPrevExp == null) print('Invalid number. Skipping previous experience update.');
    }

    // --- Save to repository ---
    doctorRepo.updateDoctorById(
      doctorId,
      fullname: newName,
      department: newDepartment,
      specialization: newSpecialization,
      gender: newGender,
      dateOfBirth: newDOB,
      startWorkingDate: newStartDate,
      phoneNumber: newPhone,
      email: newEmail,
      licenseNumber: newLicense,
      previousExperience: newPrevExp, 
      );

    print("\n Doctor information updated successfully!");
    print('----------------------------------------\n');

    final updateDoctor = doctorRepo.getDoctorById(doctorId);
    print('Updated Info:');
    _printDoctorDetails(updateDoctor);
    

  } catch (e) {
    print("Error: $e");
  }
}
void _printDoctorDetails(Doctor doctor) {
  print('Doctor ID        : ${doctor.doctorId}');
  print('Full Name        : ${doctor.fullName}');
  print('Department       : ${doctor.department.name}');
  print('Specialization   : ${doctor.specialization.name}');
  print('License Number   : ${doctor.licenseNumber}');
  print('Gender           : ${doctor.gender.name}');
  print('Age              : ${doctor.calculateAge()}');
  print('Start Working On : ${doctor.startWorkingDate.toIso8601String().substring(0, 10)}');
  print('Experience       : ${doctor.calculateTotalExperience()} years');
  print('Phone Number     : ${doctor.phoneNumber}');
  print('Email            : ${doctor.email}');
  print('----------------------------------------');
}


}
