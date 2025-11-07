import 'package:hospital/domain/entities/patient.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patient_model.g.dart';

@JsonSerializable()
class PatientModel {
  final String patientId;
  final String fullName;
  final DateTime dateOfBirth;
  final Gender gender;
  final String phoneNumber;

  PatientModel({required this.patientId, required this.fullName, required this.dateOfBirth, required this.gender, required this.phoneNumber});

  factory PatientModel.fromJson(Map<String, dynamic> json) => _$PatientModelFromJson(json);

  Map<String, dynamic> toJson() => _$PatientModelToJson(this);

  Patient toEntity(){
    return Patient.fromStorage(
      patientId: patientId, 
      fullName: fullName, 
      dateOfBirth: dateOfBirth, 
      gender: gender, 
      phoneNumber: phoneNumber);
  }

  factory PatientModel.fromEntity(Patient entity){
    return PatientModel(
      patientId: entity.patientId, 
      fullName: entity.fullName, 
      dateOfBirth: entity.dateOfBirth, 
      gender: entity.gender, 
      phoneNumber: entity.phoneNumber);
  }


}