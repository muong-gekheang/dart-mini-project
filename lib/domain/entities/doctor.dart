enum Department {
  general,       // General care
  surgery,       // Basic surgeries
  pediatrics,    // Children’s ward
  maternity,     // Pregnancy and childbirth
  emergency, 
  radiology      // X-rays and scans
}
enum Specialization{
  generalMedicine,  // General medical care
  surgeon,          // Surgical procedures
  pediatrician,     // Children’s doctor
  obstetrician,     // Pregnancy/childbirth doctor
  emergencyPhysician,// ER doctor
  radiologist       // Imaging specialist
}
enum Gender {male, female}

class Doctor{
  static int _idCounter = 1;
  final String _doctorId;
  String _fullName;
  Department _department;
  Gender _gender;
  DateTime _dateOfBirth;
  DateTime _startWorkingDate;
  String _phoneNumber;
  String _email;
  String _licenseNumber;
  Specialization _specialization;
  int _previousExperience;
  
  Doctor({
    required String fullName,
    required Department department,
    required Gender gender,
    required DateTime dateOfBirth,
    required DateTime startWorkingDate,
    required String phoneNumber,
    required String email,
    required String licenseNumber,
    required Specialization specialization,
    required int previousExperience,
  })  : _doctorId = "D${_idCounter++}",
        _fullName = fullName,
        _department = department,
        _gender = gender,
        _dateOfBirth = dateOfBirth,
        _startWorkingDate = startWorkingDate,
        _phoneNumber = phoneNumber,
        _email = email,
        _licenseNumber = licenseNumber,
        _specialization = specialization,
        _previousExperience = previousExperience{
          _vailidateExpereice(dateOfBirth: dateOfBirth, startWorkingDate: startWorkingDate, previousExperience: previousExperience);
        }

  Doctor.fromStorage({
      required String doctorId,
      required String fullName,
      required Department department,
      required Gender gender,
      required DateTime dateOfBirth,
      required DateTime startWorkingDate,
      required String phoneNumber,
      required String email,
      required String licenseNumber,
      required Specialization specialization,
      required int previousExperience,
    })  : 
          _doctorId = doctorId,
          _fullName = fullName,
          _department = department,
          _gender = gender,
          _dateOfBirth = dateOfBirth,
          _startWorkingDate = startWorkingDate,
          _phoneNumber = phoneNumber,
          _email = email,
          _licenseNumber = licenseNumber,
          _specialization = specialization,
          _previousExperience = previousExperience;

  
  String get doctorId => _doctorId;
  String get fullName => _fullName;
  Department get department => _department;
  Gender get gender => _gender;
  DateTime get dateOfBirth => _dateOfBirth;
  DateTime get startWorkingDate => _startWorkingDate;
  String get phoneNumber => _phoneNumber;
  String get email => _email;
  String get licenseNumber => _licenseNumber;
  Specialization get specialization => _specialization;
  int get previousExperience => _previousExperience;


  set department(Department department) => _department = department;
  set gender(Gender gender) => _gender = gender;
  set specialization(Specialization specialization) => _specialization = specialization;


  static void updateIdCounter(int newValue){
    if(newValue > _idCounter) _idCounter = newValue;
  }

  void _vailidateExpereice({required DateTime dateOfBirth, required DateTime startWorkingDate, required previousExperience}){
    if (previousExperience < 0 || previousExperience > 50) {
      throw ArgumentError("Previous experience must be between 0 and 50 years.");
    }

    final currentAge = calculateAge();
    final totalExp = previousExperience + (DateTime.now().year - startWorkingDate.year);
    final ageWhenStartedWorking = currentAge - totalExp;


    if (ageWhenStartedWorking < 23) {
      throw ArgumentError("Previous experience ($previousExperience years) is not realistic for the doctor's age ($currentAge).");
    }

    if (startWorkingDate.year - dateOfBirth.year < 23) {
      throw ArgumentError("The doctor cannot start working before age 23.");
    }
  }
  int calculateTotalExperience(){
    final now = DateTime.now();
    final expereinceInCurentHospital = now.year - startWorkingDate.year;
    return expereinceInCurentHospital + previousExperience;
  }

  Doctor updatePreviousExperience(int numberOfYear){
    _vailidateExpereice(dateOfBirth: dateOfBirth, startWorkingDate: startWorkingDate, previousExperience: numberOfYear);
    _previousExperience = numberOfYear;
    return this;
  }

  int calculateAge(){
    DateTime now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if(now.month < dateOfBirth.month || (now.month == dateOfBirth.month && now.day < dateOfBirth.day)){
      age--;
    }
    return age;
  }

  Doctor updateName(String newName){
    if(newName.isEmpty){
      throw ArgumentError("The name cannot be empty");
    }
    _fullName = newName;
    return this;
  }

  Doctor updatePhoneNumber(String newPhoneNumber){
    if(newPhoneNumber.isEmpty){
      throw ArgumentError("The phone number cannot be empty");
    }
    _phoneNumber = newPhoneNumber;
    return this;
  }

  Doctor updateDateOfBirth(DateTime newDateOfBirth){
    DateTime now = DateTime.now();
    int age = now.year - newDateOfBirth.year;

    if(now.month < newDateOfBirth.month || (now.month == newDateOfBirth.month && now.day < newDateOfBirth.day)){
      age--;
    }
    if(age < 23 || age > 70){
      throw ArgumentError("The age should be between 0 and 70.");
    }
    _vailidateExpereice(
    dateOfBirth: newDateOfBirth,
    startWorkingDate: _startWorkingDate,
    previousExperience: _previousExperience
  );
    _dateOfBirth = newDateOfBirth;
    return this;
  }

  Doctor updateLicenseNumber(String newLicenseNumber){
    if(newLicenseNumber.isEmpty){
      throw ArgumentError("The license number cannot be empty");
    }
    _licenseNumber = newLicenseNumber;
    return this;
  }

  Doctor updateEmail(String newEmail){
    if(newEmail.isEmpty){
      throw ArgumentError("The email cannot be empty");
    }
    _email = newEmail;
    return this;
  } 

  Doctor updateStartWorkingDate(DateTime newDate){
    if(newDate.year - dateOfBirth.year < 23){
      throw ArgumentError("The doctor age cannot younger than 23"); // In reality, the possible youngest doctor is around 23, and it is really rare.
    }
    _startWorkingDate = newDate;
    return this;
  }

}