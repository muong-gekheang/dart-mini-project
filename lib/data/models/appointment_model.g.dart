// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppointmentModel _$AppointmentModelFromJson(Map<String, dynamic> json) =>
    AppointmentModel(
      appointmentId: json['appointmentId'] as String,
      patientId: json['patientId'] as String,
      doctorId: json['doctorId'] as String,
      appointmentDate: DateTime.parse(json['appointmentDate'] as String),
      reason: json['reason'] as String,
      status: $enumDecode(_$AppointmentStatusEnumMap, json['status']),
      medicalRecordId: json['medicalRecordId'] as String?,
    );

Map<String, dynamic> _$AppointmentModelToJson(AppointmentModel instance) =>
    <String, dynamic>{
      'appointmentId': instance.appointmentId,
      'patientId': instance.patientId,
      'doctorId': instance.doctorId,
      'appointmentDate': instance.appointmentDate.toIso8601String(),
      'reason': instance.reason,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
      'medicalRecordId': instance.medicalRecordId,
    };

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.scheduled: 'scheduled',
  AppointmentStatus.completed: 'completed',
  AppointmentStatus.canceled: 'canceled',
  AppointmentStatus.noShow: 'noShow',
};
