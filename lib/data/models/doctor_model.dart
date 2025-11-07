import 'package:json_annotation/json_annotation.dart';
import 'package:hospital/domain/entities/doctor.dart';

part 'doctor_model.g.dart';

@JsonSerializable()
class DoctorModel {
  final String doctorId;
  final String fullName;
  final Department department;
  final Gender gender;
  final DateTime dateOfBirth;
  final DateTime startWorkingDate; 
  final String phoneNumber;
  final String email;
  final String licenseNumber;
  final Specialization specialization;
  final int previousExperience;

  DoctorModel({
    required this.doctorId, required this.fullName, required this.department, required this.gender, required this.dateOfBirth, required this.startWorkingDate, required this.phoneNumber, required this.email, required this.licenseNumber, required this.specialization, required this.previousExperience
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) => _$DoctorModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$DoctorModelToJson(this);

  Doctor toEntity(){
    return Doctor.fromStorage(
      doctorId: doctorId,
      fullName: fullName,
      department: department,
      gender: gender,
      dateOfBirth: dateOfBirth,
      startWorkingDate: startWorkingDate,
      phoneNumber: phoneNumber,
      email: email,
      licenseNumber: licenseNumber,
      specialization: specialization,
      previousExperience: previousExperience,
    );
  }

  factory DoctorModel.fromEntity(Doctor entity){
    return DoctorModel(
      doctorId: entity.doctorId,
      fullName: entity.fullName,
      department: entity.department,
      gender: entity.gender,
      dateOfBirth: entity.dateOfBirth,
      startWorkingDate: entity.startWorkingDate,
      phoneNumber: entity.phoneNumber,
      email: entity.email,
      licenseNumber: entity.licenseNumber,
      specialization: entity.specialization,
      previousExperience: entity.previousExperience,
    );
  }
}
