import 'dart:convert';
import 'dart:io';

import 'package:hospital/data/models/medical_model.dart';
import 'package:hospital/domain/entities/medical_record.dart';

class MedicalRecordRepository {
  final String filePath;

  MedicalRecordRepository({required this.filePath}){
    loadAppointmentFromFile();
  }

  void loadAppointmentFromFile(){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final content = file.readAsStringSync();
    if(content.trim().isEmpty) return;

    final List<dynamic> jsonData = jsonDecode(content);
    int maxId = 0;

    for(var m in jsonData){
      final id = m['medicalRecordId'] as String?;
      final numPart = id != null ? int.tryParse(id.substring(1)): null;
      if(numPart != null && numPart > maxId) maxId = numPart;
    }
    MedicalRecord.updateIdCounter(maxId + 1); 
  }

  void addMedicalRecord(MedicalRecord medicalRecord){
    final file = File(filePath);

    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final content = file.readAsStringSync();
    List<dynamic> jsonData = [];
    if(content.trim().isNotEmpty){
      jsonData = jsonDecode(content);
    }

    final MedicalRecordModel medicalRecordModel = MedicalRecordModel.fromEntity(medicalRecord);
    final newMedicalRecordJson = medicalRecordModel.toJson();
    jsonData.add(newMedicalRecordJson);

    final prettyContent = const JsonEncoder.withIndent('  ').convert(jsonData);
    file.writeAsStringSync(prettyContent, flush: true);
  }
  List<MedicalRecord> getAllMedicalRecords(){
    final file = File (filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exists");
    }
    final content = file.readAsStringSync();

    if(content.trim().isEmpty){
      return [];
    }
    final List<dynamic> jsonData = jsonDecode(content);
    return jsonData
      .map((json) => MedicalRecordModel.fromJson(json).toEntity())
      .toList();
  }

  MedicalRecord getMedicalRecordById(String medicalRecordId){
    final medicalRecords = getAllMedicalRecords();
    final medicalRecord = medicalRecords.firstWhere((m) => m.medicalRecordId.toLowerCase() == medicalRecordId.toLowerCase(), orElse: () => throw Exception("The medical record with this id is not exist"));
    return medicalRecord;
  }

  void deleteMedicalRecordById(String medicalRecordId){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final medicalRecords = getAllMedicalRecords();
    final index = medicalRecords.indexWhere((m) => m.medicalRecordId.toLowerCase() ==  medicalRecordId.toLowerCase());

    medicalRecords.removeAt(index);
    final updatedContent = medicalRecords.map((m) => MedicalRecordModel.fromEntity(m).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedContent);

    file.writeAsStringSync(prettyContent, flush: true);
  }

  void updateMedicalRecordById(String medicalRecordId, {DateTime? date, String? diagnosis, String? treatment, List<String>? medicines, String? notes}){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("the file is not exist");
    }
    final medicalRecords = getAllMedicalRecords();
    final index = medicalRecords.indexWhere((m) => m.medicalRecordId.toLowerCase() == medicalRecordId.toLowerCase());
    if(index == -1){
      throw Exception("The medical record with this id isn't exist");
    }
    final medicalRecord = medicalRecords[index];
    if(date != null) medicalRecord.date = date;
    if(diagnosis != null && diagnosis.trim().isNotEmpty) medicalRecord.updateNewDiagnosis(diagnosis); 
    if(treatment != null && treatment.trim().isNotEmpty) medicalRecord.updateNewTreatment(treatment);
    if(medicines != null) medicalRecord.updateNewMedicines(medicines);
    if(notes != null) medicalRecord.notes = notes;

    final updatedJson = medicalRecords.map((m) => MedicalRecordModel.fromEntity(m).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedJson);
    file.writeAsStringSync(prettyContent, flush: true);
  }

}