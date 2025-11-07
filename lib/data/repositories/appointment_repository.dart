import 'dart:convert';
import 'dart:io';

import 'package:hospital/data/models/appointment_model.dart';
import 'package:hospital/data/models/medical_model.dart';
import 'package:hospital/domain/entities/appointment.dart';
import 'package:hospital/data/repositories/medical_record_repository.dart';
import 'package:hospital/domain/entities/medical_record.dart';
import 'package:hospital/data/repositories/medical_record_repository.dart';

class AppointmentRepository {
  final String filePath;
  final medicalRepo = MedicalRecordRepository(filePath: 'lib/data/json/medical_record.json');

  AppointmentRepository({required this.filePath}){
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

    for(var d in jsonData){
      final id = d['appointmentId'] as String;
      final numPart = int.tryParse(id.substring(1));
      if(numPart != null && numPart > maxId) maxId = numPart;
    }
    Appointment.updateIdCounter(maxId + 1); 
  }

  void addAppointment(Appointment appointment){
    final file = File(filePath);

    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final content = file.readAsStringSync();
    List<dynamic> jsonData = [];
    if(content.trim().isNotEmpty){
      jsonData = jsonDecode(content);
    }
    final AppointmentModel appointmentModel = AppointmentModel.fromEntity(appointment);
    final appointmentJson = appointmentModel.toJson();
    jsonData.add(appointmentJson);
    
    final prettyContent = JsonEncoder.withIndent('  ').convert(jsonData);
    file.writeAsStringSync(prettyContent, flush: true);
  }

  List<Appointment> getAllAppointment(){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("The file is not exist");
    }

    final content = file.readAsStringSync();
    if(content.trim().isEmpty){
      return [];
    }
    final List<dynamic> jsonData = jsonDecode(content);

    return jsonData.map((json) => AppointmentModel.fromJson(json).toEntity()).toList();
  }

  Appointment getAppointmentById(String appointmentId){
    final appointments = getAllAppointment();
    final appointment = appointments.firstWhere((a) => a.appointmentId.toLowerCase() == appointmentId.toLowerCase(), orElse: () => throw Exception("The appointment with this id is not exist"));
    
    return appointment;
  }

  List<Appointment> getAllAppointmentByDoctorId(String doctorId){
    final appointment = getAllAppointment();
    List<Appointment> result = appointment.where((a) => a.doctorId.toLowerCase() == doctorId.toLowerCase()).toList();

    return result;
  }
  List<Appointment> getAllAppointmentByPatientId(String patientId){
    final appointments = getAllAppointment();
    List<Appointment> result = appointments.where((a) => a.patientId.toLowerCase() == patientId.toLowerCase()).toList();

    return result;
  }

  void deleteAppoinmentById(String appointmentId){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final appointments = getAllAppointment();
    final index = appointments.indexWhere((a) => a.appointmentId.toLowerCase() == appointmentId.toLowerCase());

    if(index == -1){
      throw Exception("The appointment with this id is not exist");
    }
    appointments.removeAt(index);

    final updatedData = appointments.map((a) => AppointmentModel.fromEntity(a).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedData);
    file.writeAsStringSync(prettyContent, flush: true);
     

  }

  void updateAppointmentById(String appointmentId, {String? patientId, String? doctorId, DateTime? appointmentDate, String? reason, AppointmentStatus? status, String? medicalRecordId}){
    final file = File(filePath);
    if(!file.existsSync()){
      throw Exception("The file is not exist.");
    }
    final appointments = getAllAppointment();

    final index = appointments.indexWhere((a) => a.appointmentId.toLowerCase() == appointmentId.toLowerCase());

    if(index == -1){
      throw Exception ("The appointment with this id is not exist");
    }

    final appointment = appointments[index];
    if(patientId != null && patientId.trim().isNotEmpty) appointment.updatePatientId(patientId);
    if(doctorId != null && doctorId.trim().isNotEmpty) appointment.updateDoctorId(doctorId);
    if(reason != null && reason.trim().isNotEmpty) appointment.updateReason(reason);
    if(appointmentDate != null) appointment.appointmentDate = appointmentDate;
    if(status != null) appointment.status = status;
    if(medicalRecordId != null && medicalRecordId.trim().isNotEmpty) appointment.addMedicalRecordId(medicalRecordId);
    final updatedJson = appointments.map((a) => AppointmentModel.fromEntity(a).toJson()).toList();

    final prettyContent = JsonEncoder.withIndent('  ').convert(updatedJson);

    file.writeAsStringSync(prettyContent, flush: true);
  }


  


}