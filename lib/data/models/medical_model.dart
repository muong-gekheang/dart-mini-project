import 'package:hospital/domain/entities/medical_record.dart';
import 'package:json_annotation/json_annotation.dart';
part 'medical_model.g.dart';

@JsonSerializable()
class MedicalRecordModel {
  final String medicalRecordId;
  final DateTime date;
  final String diagnosis;
  final String treatment; 
  final List<String> medicines;
  final String notes;

  MedicalRecordModel({required this.medicalRecordId, required this.date, required this.diagnosis, required this.treatment, required this.medicines, required this.notes
  });

  factory MedicalRecordModel.fromJson(Map<String, dynamic> json) => _$MedicalRecordModelFromJson(json);

  Map<String,dynamic> toJson() => _$MedicalRecordModelToJson(this); 

  MedicalRecord toEntity(){
    return MedicalRecord.fromStorage(
      medicalRecordId: medicalRecordId, 
      date: date, 
      diagnosis: diagnosis, 
      treatment: treatment, 
      medicines: medicines, 
      notes: notes);
  }
  factory MedicalRecordModel.fromEntity(MedicalRecord entity){
    return MedicalRecordModel(
      medicalRecordId: entity.medicalRecordId, 
      date: entity.date, 
      diagnosis: entity.diagnosis, 
      treatment: entity.treatment, 
      medicines: entity.medicines, 
      notes: entity.notes);
  }
  }