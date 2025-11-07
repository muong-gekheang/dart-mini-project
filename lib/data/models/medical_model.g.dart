// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedicalRecordModel _$MedicalRecordModelFromJson(Map<String, dynamic> json) =>
    MedicalRecordModel(
      medicalRecordId: json['medicalRecordId'] as String,
      date: DateTime.parse(json['date'] as String),
      diagnosis: json['diagnosis'] as String,
      treatment: json['treatment'] as String,
      medicines: (json['medicines'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      notes: json['notes'] as String,
    );

Map<String, dynamic> _$MedicalRecordModelToJson(MedicalRecordModel instance) =>
    <String, dynamic>{
      'medicalRecordId': instance.medicalRecordId,
      'date': instance.date.toIso8601String(),
      'diagnosis': instance.diagnosis,
      'treatment': instance.treatment,
      'medicines': instance.medicines,
      'notes': instance.notes,
    };
