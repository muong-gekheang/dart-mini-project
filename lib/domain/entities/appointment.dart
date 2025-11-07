enum AppointmentStatus { scheduled, completed, canceled, noShow }
class Appointment {
  static int _idCounter = 1;
  final String _appointmentId;
  String _patientId;
  String _doctorId;
  DateTime _appointmentDate;
  String _reason;
  AppointmentStatus _status;
  String? _medicalRecordId;

  
  Appointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String reason,
  })  : _appointmentId = "A${_idCounter++}",
        _patientId = patientId,
        _doctorId = doctorId,
        _appointmentDate = appointmentDate,
        _reason = reason,
        _status = AppointmentStatus.scheduled;

  Appointment.fromStorage({
    required String appointmentId,
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String reason,
    required AppointmentStatus status,
    String? medicalRecordId,
  })  : _appointmentId = appointmentId,
        _patientId = patientId,
        _doctorId = doctorId,
        _appointmentDate = appointmentDate,
        _reason = reason,
        _status = status,
        _medicalRecordId = medicalRecordId;
  
  String get appointmentId => _appointmentId;
  String get patientId => _patientId;
  String get doctorId => _doctorId;
  DateTime get appointmentDate => _appointmentDate;
  String get reason => _reason;
  AppointmentStatus get status => _status;
  String? get medicalRecordId => _medicalRecordId;

  set appointmentDate(DateTime appointmentDate) => _appointmentDate = appointmentDate;
  set status(AppointmentStatus status) => _status = status;

  static void updateIdCounter(int newValue){
    if(newValue > _idCounter) _idCounter = newValue;
  }
  
  Appointment updatePatientId(String newPatientId) {
    if(newPatientId.isEmpty){
      throw ArgumentError("The patientId cannot be empty");
    }
    _patientId = newPatientId;
    return this;
  }
  Appointment updateDoctorId(String newDoctorId){
    if(newDoctorId.isEmpty){
      throw ArgumentError("The doctor id cannot be empty");
    }
    _doctorId = newDoctorId;
    return this;
  }

  Appointment updateReason(String newReason) {
    if(newReason.isEmpty){
      throw ArgumentError("The reason cannot be emtpy");
    }
    _reason = newReason;
    return this;
  }


  void markCompleted() {
  _status = AppointmentStatus.completed;
  }

  void markCanceled() {
    _status = AppointmentStatus.canceled;
  }

  void markNoShow() {
    _status = AppointmentStatus.noShow;
  }
  
  bool isSchedule() => _status == AppointmentStatus.scheduled;

  Appointment addMedicalRecordId(String medicalRecordId) {
    if(medicalRecordId.isEmpty){
      throw ArgumentError("The medical record id cannot be empty");
    }
    _medicalRecordId = medicalRecordId;
    return this;
  }

  Appointment deleteMedicalRecord(String medicalRecordId){
    _medicalRecordId = null;
    return this;
  }

}