import 'package:hospital/data/repositories/appointment_repository.dart';
import 'package:hospital/data/repositories/doctor_repository.dart';
import 'package:hospital/data/repositories/medical_record_repository.dart';
import 'package:hospital/data/repositories/patient_repository.dart';
import 'package:hospital/domain/entities/appointment.dart';
import 'package:hospital/domain/entities/doctor.dart';
import 'package:hospital/domain/entities/medical_record.dart';
import 'package:hospital/domain/entities/patient.dart';

class Appointmentservice {
  final AppointmentRepository appointmentRepo;
  final MedicalRecordRepository medicalRepo;
  final DoctorRepository doctorRepo;
  final PatientRepository patientRepo;

  Appointmentservice({required this.appointmentRepo, required this.medicalRepo, required this.doctorRepo, required this.patientRepo});
  
  void bookAnAppointment(String patientId, String doctorId, DateTime appointmentDate, String reason){
    final appointments = appointmentRepo.getAllAppointment();

    final Doctor doctor;
    try{
      doctor = doctorRepo.getDoctorById(doctorId);
    } catch (e){
      throw Exception("The appointment cannot be booked, due to the doctor with this id: $doctorId is not exist");
    }

    final Patient patient;
    try{
      patient = patientRepo.getPatientById(patientId);
    } catch(e){
      throw Exception("The appointment cannot be booked, due to the patient with this id: $patientId is not exist");
    }


    final now = DateTime.now();
    if(appointmentDate.isBefore(now)) throw Exception("Cannot book an appointment in the past");

    final doctorIsUnAvailable = appointments.any((a) => a.doctorId.toLowerCase() == doctorId.toLowerCase() && a.appointmentDate == appointmentDate);
    
    if(doctorIsUnAvailable) throw Exception("The doctor is not available at this time");

    final duplicateAppointment = appointments.any((a) => 
      a.doctorId.toLowerCase() == doctorId.toLowerCase() && 
      a.patientId.toLowerCase() == patientId.toLowerCase() && 
      a.appointmentDate == appointmentDate);

      if(duplicateAppointment) throw Exception("Patient has already has an appointment with this doctor at this time");


    final appointment = Appointment(
      patientId: patientId, 
      doctorId: doctorId, 
      appointmentDate: appointmentDate, 
      reason: reason);

      appointmentRepo.addAppointment(appointment);
  }
  void addMedicalRecordToAnAppointment(String appointmentId, MedicalRecord medicalRecord){
    medicalRepo.addMedicalRecord(medicalRecord);
    
    Appointment appointment = appointmentRepo.getAppointmentById(appointmentId);
    
    appointment.addMedicalRecordId(medicalRecord.medicalRecordId);
     
    appointmentRepo.updateAppointmentById(
      appointmentId,
      medicalRecordId: medicalRecord.medicalRecordId      
      );
  }

  void deleteAppointmentById(String appointmentId){
    final appointment = appointmentRepo.getAppointmentById(appointmentId);
    if(appointment.status == AppointmentStatus.completed || appointment.medicalRecordId != null){
      throw Exception("Cannot delete an appointment because it is completed and includes a medical record");
    }
    appointmentRepo.deleteAppoinmentById(appointmentId);
  }
}