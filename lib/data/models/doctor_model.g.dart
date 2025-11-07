// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorModel _$DoctorModelFromJson(Map<String, dynamic> json) => DoctorModel(
  doctorId: json['doctorId'] as String,
  fullName: json['fullName'] as String,
  department: $enumDecode(_$DepartmentEnumMap, json['department']),
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
  startWorkingDate: DateTime.parse(json['startWorkingDate'] as String),
  phoneNumber: json['phoneNumber'] as String,
  email: json['email'] as String,
  licenseNumber: json['licenseNumber'] as String,
  specialization: $enumDecode(_$SpecializationEnumMap, json['specialization']),
  previousExperience: (json['previousExperience'] as num).toInt(),
);

Map<String, dynamic> _$DoctorModelToJson(DoctorModel instance) =>
    <String, dynamic>{
      'doctorId': instance.doctorId,
      'fullName': instance.fullName,
      'department': _$DepartmentEnumMap[instance.department]!,
      'gender': _$GenderEnumMap[instance.gender]!,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'startWorkingDate': instance.startWorkingDate.toIso8601String(),
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'licenseNumber': instance.licenseNumber,
      'specialization': _$SpecializationEnumMap[instance.specialization]!,
      'previousExperience': instance.previousExperience,
    };

const _$DepartmentEnumMap = {
  Department.general: 'general',
  Department.surgery: 'surgery',
  Department.pediatrics: 'pediatrics',
  Department.maternity: 'maternity',
  Department.emergency: 'emergency',
  Department.radiology: 'radiology',
};

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};

const _$SpecializationEnumMap = {
  Specialization.generalMedicine: 'generalMedicine',
  Specialization.surgeon: 'surgeon',
  Specialization.pediatrician: 'pediatrician',
  Specialization.obstetrician: 'obstetrician',
  Specialization.emergencyPhysician: 'emergencyPhysician',
  Specialization.radiologist: 'radiologist',
};
