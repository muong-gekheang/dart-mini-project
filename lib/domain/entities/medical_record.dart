class MedicalRecord {
  static int _idCounter = 1;
  final String _medicalRecordId;
  DateTime _date;
  String _diagnosis;
  String _treatment; 
  List<String> _medicines;
  String _notes;

  MedicalRecord({required DateTime date, required String diagnosis, required String treatment, required List<String> medicines, String? notes}): 
    _medicalRecordId = "M${_idCounter++}",
    _date = date,
    _diagnosis = diagnosis,
    _treatment = treatment,
    _medicines = medicines,
    _notes = notes ?? 'N/A';
  
  MedicalRecord.fromStorage({
    required String medicalRecordId,
    required DateTime date,
    required String diagnosis,
    required String treatment, 
    required List<String> medicines,
    required String notes
  }): _medicalRecordId = medicalRecordId,
      _date = date,
      _diagnosis = diagnosis,
      _treatment = treatment, 
      _medicines = medicines,
      _notes = notes;

  String get medicalRecordId => _medicalRecordId;
  DateTime get date => _date;
  String get diagnosis => _diagnosis;
  String get treatment => _treatment;
  List<String> get medicines => List.unmodifiable(_medicines); 
  String get notes => _notes;

  set notes(String newNotes) => _notes = newNotes.isEmpty ? 'N/A' : newNotes;
  set date(DateTime newDate) => _date = newDate;
  
  static void updateIdCounter(int newValue){
    if(newValue > _idCounter) _idCounter = newValue;
  }

  MedicalRecord addNewMedicine(String medicine){
    if(medicine.trim().isNotEmpty){
      _medicines.add(medicine);
    }
    return this;
  }
  
  MedicalRecord updateNewMedicines(List<String> newMedicines){
    if(newMedicines.isEmpty || newMedicines.any((m) => m.trim().isEmpty)){
      throw Exception("The medicine list cannot be empty and cannot contain empty medicine names");
    }
    _medicines = List.from(newMedicines); // List.from is a built-in Dart constructor that creates a new list containing all the elements of another iterable or list.
    return this;
  }

  MedicalRecord removeMedicine(String medicine){
    _medicines.removeWhere((m) => m == medicine);
    return this;
  }

  MedicalRecord updateNewDiagnosis(String newDiagnosis){
    if(newDiagnosis.trim().isEmpty){
      throw Exception("The diagnosis cannot be empty");
    }
    _diagnosis = newDiagnosis;
    return this;
  }
  MedicalRecord updateNewTreatment(String newTreatment){
    if(newTreatment.trim().isEmpty){
      throw Exception("The treatment cannot be empty");
    }
    _treatment = newTreatment;
    return this;
  }

}
