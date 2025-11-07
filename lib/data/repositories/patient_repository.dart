import 'dart:convert';
import 'dart:io';
import 'package:hospital/data/models/patient_model.dart';
import 'package:hospital/domain/entities/patient.dart';
class PatientRepository {
  final String filePath;

  PatientRepository({required this.filePath}){
    loadPatientFromFile();
  }

  void loadPatientFromFile(){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final content = file.readAsStringSync();
    if(content.trim().isEmpty) return;

    final List<dynamic> jsonData = jsonDecode(content);
    int maxId = 0;

    for(var p in jsonData){
      final id = p['patientId'] as String;
      final numPart = int.tryParse(id.substring(1));
      if(numPart != null && numPart > maxId) maxId = numPart;
    }
    Patient.updateIdCounter(maxId + 1);
  }

  void addPatient(Patient patient){
    loadPatientFromFile();
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exists");
    }

    final content = file.readAsStringSync();
    List<dynamic> jsonData = [];
    if(content.trim().isNotEmpty){
      jsonData = jsonDecode(content);
    }

    final PatientModel patientModel = PatientModel.fromEntity(patient);
    final newPatientJson = patientModel.toJson();
  
    jsonData.add(newPatientJson);

    final prettyContent = const JsonEncoder.withIndent('  ').convert(jsonData);
    file.writeAsStringSync(prettyContent, flush: true); 
  }

  List<Patient> getAllPatient(){
    final file = File(filePath);

    if(!file.existsSync()){
      throw Exception("the file is not exists");
    }

    final content = file.readAsStringSync();

    if(content.trim().isEmpty){
      return [];
    }

    final List<dynamic> jsonData = jsonDecode(content);
    return jsonData
      .map((json) => PatientModel.fromJson(json).toEntity())
      .toList();
  }

  Patient getPatientById (String patientId){
    final patients = getAllPatient();

    final patient = patients.firstWhere((p) => p.patientId.toLowerCase() == patientId.toLowerCase(), orElse: () => throw Exception("The patient with this id is not exist"));

    return patient;
  }

  List<Patient> searchPatientByName(String name){
    final patients = getAllPatient();
    List<Patient> result = patients.where((p) => p.fullName.toLowerCase().contains(name.toLowerCase())).toList();
    if(result.isEmpty){
      throw Exception("There is no patient with this name; $name");
    }
    return result;
  }

  void deletePatientById(String patientId){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final patients = getAllPatient();

    final index = patients.indexWhere((p) => p.patientId.toLowerCase() == patientId.toLowerCase());

    if(index == -1){
      throw Exception("The patient with this id is not exist");
    }
    patients.removeAt(index);

    final updatedJsonData = patients.map((p) => PatientModel.fromEntity(p).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedJsonData);
    file.writeAsStringSync(prettyContent, flush: true);

  }

  void updatePatientById(String patientId, {String? fullName, DateTime? dateOfBirth, Gender? gender, String? phoneNUmber}){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final patients = getAllPatient();

    final index = patients.indexWhere((p) =>p.patientId.toLowerCase() == patientId.toLowerCase());

    if(index == -1){
      throw Exception("The patient with this id is not exist");
    }

    final patient = patients[index];

    if(fullName != null && fullName.trim().isNotEmpty) patient.updateName(fullName);
    if(dateOfBirth != null) patient.updateDateOfBirth(dateOfBirth);
    if(phoneNUmber != null && phoneNUmber.trim().isNotEmpty) patient.updatePhoneNumber(phoneNUmber);
    if(gender != null) patient.gender = gender;

    final updatedJsonData = patients.map((p) => PatientModel.fromEntity(p).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedJsonData) ;
    file.writeAsStringSync(prettyContent, flush: true);
  }
}