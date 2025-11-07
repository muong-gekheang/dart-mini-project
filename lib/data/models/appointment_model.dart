import 'package:json_annotation/json_annotation.dart';
import 'package:hospital/domain/entities/appointment.dart';

part 'appointment_model.g.dart';

@JsonSerializable()
class AppointmentModel {
  final String appointmentId;
  final String patientId;
  final String doctorId;
  final DateTime appointmentDate;
  final String reason;
  final AppointmentStatus status;
  final String? medicalRecordId;

  AppointmentModel({required this.appointmentId, required this.patientId, required this.doctorId, required this.appointmentDate, required this.reason, required this.status, required this.medicalRecordId});

  factory AppointmentModel.fromJson(Map<String, dynamic> json) => _$AppointmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppointmentModelToJson(this);

  Appointment toEntity() {
    return Appointment.fromStorage(
      appointmentId: appointmentId,
      patientId: patientId,
      doctorId: doctorId,
      appointmentDate: appointmentDate,
      reason: reason,
      status: status,
      medicalRecordId: medicalRecordId,
    );
  }
  
  factory AppointmentModel.fromEntity(Appointment entity) {
    return AppointmentModel(
      appointmentId: entity.appointmentId,
      patientId: entity.patientId,
      doctorId: entity.doctorId,
      appointmentDate: entity.appointmentDate,
      reason: entity.reason,
      status: entity.status,
      medicalRecordId: entity.medicalRecordId,
    );
  }
}