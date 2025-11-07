import 'dart:convert';
import 'dart:io';
import 'package:hospital/data/models/doctor_model.dart';
import 'package:hospital/domain/entities/doctor.dart';
class DoctorRepository {
  final String filePath;
  
  DoctorRepository({required this.filePath}){
    loadDoctorFromFile();
  }

  void loadDoctorFromFile(){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final content = file.readAsStringSync();
    if(content.trim().isEmpty) return;

    final List<dynamic> jsonData = jsonDecode(content);
    int maxId = 0;

    for(var d in jsonData){
      final id = d['doctorId'] as String;
      final numPart = int.tryParse(id.substring(1));
      if(numPart != null && numPart > maxId) maxId = numPart;
    }
    Doctor.updateIdCounter(maxId + 1); // this static method is able to call via the imported file
  }

  void addDoctor(Doctor doctor){
    final file = File(filePath);

    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final content = file.readAsStringSync();
    List<dynamic> jsonData = [];
    if(content.trim().isNotEmpty){
      jsonData = jsonDecode(content);
    }

    final DoctorModel doctorModel = DoctorModel.fromEntity(doctor);
    final newDoctorJson = doctorModel.toJson();
    jsonData.add(newDoctorJson);

    final prettyContent = const JsonEncoder.withIndent('  ').convert(jsonData);
    file.writeAsStringSync(prettyContent, flush: true);
  }

  List<Doctor> getAllDoctors(){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("The file is not exist");
    }

    final content = file.readAsStringSync();
    if(content.trim().isEmpty){
      return [];
    }
    final List<dynamic> jsonData = jsonDecode(content);

    return jsonData.map((json) => DoctorModel.fromJson(json).toEntity()).toList();
  }

  Doctor getDoctorById(String doctorId){
    final doctors = getAllDoctors();
    final doctor = doctors.firstWhere((d) => d.doctorId.toLowerCase() == doctorId.toLowerCase(), orElse: () => throw Exception("The doctor with this id is not exist"));
    
    return doctor;
  }

  List<Doctor> searchDoctorByName(String doctorName){
    final doctors = getAllDoctors();
    List<Doctor> result = doctors.where((p) => p.fullName.toLowerCase().contains(doctorName.toLowerCase())).toList();
    if(result.isEmpty){
      throw Exception("There is no doctor with this name $doctorName");
    }
    return result;
  }
  void deleteDoctorById(String doctorId){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final doctors = getAllDoctors();
    final index = doctors.indexWhere((d) => d.doctorId.toLowerCase() == doctorId.toLowerCase());

    if(index == -1){
      throw Exception("the doctor with this id is not exist");
    }
    doctors.removeAt(index);

    final updateContent = doctors.map((d) => DoctorModel.fromEntity(d).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updateContent);
    file.writeAsStringSync(prettyContent, flush: true);
  }

  void updateDoctorById(String doctorId, {String? fullname, Department? department, Gender? gender, DateTime? dateOfBirth, DateTime? startWorkingDate, String? phoneNumber, String? email, String? licenseNumber, Specialization? specialization, int? previousExperience}){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final doctors = getAllDoctors();
    
    final index = doctors.indexWhere((d) => d.doctorId.toLowerCase() == doctorId.toLowerCase());

    if(index == -1){
      throw Exception("The doctor with this id is not exists");
    }

    final doctor = doctors[index];
    if(fullname != null && fullname.trim().isNotEmpty) doctor.updateName(fullname);
    if(department != null) doctor.department = department;
    if(gender != null) doctor.gender = gender;
    if(dateOfBirth != null) doctor.updateDateOfBirth(dateOfBirth);
    if(startWorkingDate != null) doctor.updateStartWorkingDate(startWorkingDate);
    if(phoneNumber != null && phoneNumber.trim().isNotEmpty) doctor.updatePhoneNumber(phoneNumber);
    if(email != null && email.trim().isNotEmpty) doctor.updateEmail(email);
    if(licenseNumber != null && licenseNumber.trim().isNotEmpty) doctor.updateLicenseNumber(licenseNumber);
    if(specialization != null) doctor.specialization = specialization;
    if(previousExperience != null) doctor.updatePreviousExperience(previousExperience);

    final updatedJson = doctors.map((d) => DoctorModel.fromEntity(d).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedJson);

    file.writeAsStringSync(prettyContent, flush: true);

  }
}