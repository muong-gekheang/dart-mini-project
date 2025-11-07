enum Gender {male, female}
class Patient {
  static int _idCounter = 1;
  final String _patientId;
  String _fullName;
  DateTime _dateOfBirth;
  Gender _gender;
  String _phoneNumber;


  Patient({
    required String fullName,
    required DateTime dateOfBirth,
    required Gender gender,
    required String phoneNumber,
  })  : _patientId = "P${_idCounter++}",
        _fullName = fullName,
        _dateOfBirth = dateOfBirth,
        _gender = gender,
        _phoneNumber = phoneNumber;


    Patient.fromStorage({
    required String patientId,
    required String fullName,
    required DateTime dateOfBirth,
    required Gender gender,
    required String phoneNumber,
  })  : _patientId = patientId,
        _fullName = fullName,
        _dateOfBirth = dateOfBirth,
        _gender = gender,
        _phoneNumber = phoneNumber;


  String get patientId => _patientId;
  String get fullName => _fullName;
  DateTime get dateOfBirth => _dateOfBirth;
  Gender get gender => _gender;
  String get phoneNumber => _phoneNumber;
  set gender(Gender gender) => _gender = gender;

  static void updateIdCounter(int value){
    if(value > _idCounter) _idCounter = value;
  }
  int calculateAge(){
    DateTime now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if(now.month < dateOfBirth.month || (now.month == dateOfBirth.month && now.day < dateOfBirth.day)){
      age--;
    }
    return age;
  }

  Patient updateName(String newName){
    if(newName.isEmpty){
      throw ArgumentError("The name cannot be empty");
    }
    _fullName = newName;
    return this;
  }

  Patient updatePhoneNumber(String newPhoneNumber){
    if(newPhoneNumber.isEmpty){
      throw ArgumentError("The phone number can't be empty");
    }
    _phoneNumber = newPhoneNumber;
    return this;
  }
  Patient updateDateOfBirth(DateTime newDateOfBirth){
    DateTime now = DateTime.now();
    int age = now.year - newDateOfBirth.year;

    if(now.month < newDateOfBirth.month || (now.month == newDateOfBirth.month && now.day < newDateOfBirth.day)){
      age--;
    }
    if(age < 0 || age > 100){
      throw ArgumentError("The age should be between 0 and 100.");
    }
    _dateOfBirth = newDateOfBirth;
    return this;
  }
  

}