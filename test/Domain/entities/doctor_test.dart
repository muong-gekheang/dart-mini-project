import 'package:test/test.dart';
import 'package:hospital/domain/entities/doctor.dart'; // <-- replace with your actual file

void main() {
  group('Doctor Class Tests', () {
    test('Create a doctor and check initial values', () {
      final doctor = Doctor(
        fullName: 'Dr. Ethan Carter',
        department: Department.general,
        gender: Gender.male,
        dateOfBirth: DateTime(1980, 3, 15),
        startWorkingDate: DateTime(2005, 6, 1),
        phoneNumber: '0987654321',
        email: 'ethan.carter@cityhospital.com',
        licenseNumber: 'LIC123456',
        specialization: Specialization.generalMedicine,
        previousExperience: 0,
      );

      expect(doctor.doctorId, 'D1');
      expect(doctor.fullName, 'Dr. Ethan Carter');
      expect(doctor.department, Department.general);
      expect(doctor.gender, Gender.male);
      expect(doctor.phoneNumber, '0987654321');
      expect(doctor.email, 'ethan.carter@cityhospital.com');
      expect(doctor.licenseNumber, 'LIC123456');
      expect(doctor.specialization, Specialization.generalMedicine);
      expect(doctor.previousExperience, 0);

      final expectedTotalExperience = 0 + (DateTime.now().year - 2005);
      expect(doctor.calculateTotalExperience(), expectedTotalExperience);
    });

    test('Update doctor name', () {
      final doctor = Doctor(
        fullName: 'Olivia Reed',
        department: Department.pediatrics,
        gender: Gender.female,
        dateOfBirth: DateTime(1985, 7, 20),
        startWorkingDate: DateTime(2015, 5, 1),
        phoneNumber: '0912345678',
        email: 'olivia.reed@cityhospital.com',
        licenseNumber: 'LIC654321',
        specialization: Specialization.pediatrician,
        previousExperience: 1,
      );

      doctor.updateName('Olivia Kim');
      expect(doctor.fullName, 'Olivia Kim');
      expect(() => doctor.updateName(''), throwsArgumentError);
    });

    test('Update phone number', () {
      final doctor = Doctor(
        fullName: 'Samuel Lopez',
        department: Department.surgery,
        gender: Gender.male,
        dateOfBirth: DateTime(1978, 11, 3),
        startWorkingDate: DateTime(2014, 4, 1),
        phoneNumber: '0998877665',
        email: 'samuel.lopez@cityhospital.com',
        licenseNumber: 'LIC789123',
        specialization: Specialization.surgeon,
        previousExperience: 3,
      );

      doctor.updatePhoneNumber('0991122334');
      expect(doctor.phoneNumber, '0991122334');
      expect(() => doctor.updatePhoneNumber(''), throwsArgumentError);
    });

    test('Update email and license number', () {
      final doctor = Doctor(
        fullName: 'Isabella He',
        department: Department.maternity,
        gender: Gender.female,
        dateOfBirth: DateTime(1983, 2, 18),
        startWorkingDate: DateTime(2015, 9, 1),
        phoneNumber: '0965544332',
        email: 'isabella.he@cityhospital.com',
        licenseNumber: 'LIC321654',
        specialization: Specialization.obstetrician,
        previousExperience: 0,
      );

      doctor.updateEmail('isabella.lee@cityhospital.com');
      doctor.updateLicenseNumber('LIC999888');
      expect(doctor.email, 'isabella.lee@cityhospital.com');
      expect(doctor.licenseNumber, 'LIC999888');

      expect(() => doctor.updateEmail(''), throwsArgumentError);
      expect(() => doctor.updateLicenseNumber(''), throwsArgumentError);
    });

    test('Update previous experience with validation', () {
      final doctor = Doctor(
        fullName: 'Dr. Michael Park',
        department: Department.emergency,
        gender: Gender.male,
        dateOfBirth: DateTime(1975, 6, 5),
        startWorkingDate: DateTime(2015, 1, 1),
        phoneNumber: '0977112233',
        email: 'michael.park@cityhospital.com',
        licenseNumber: 'LIC112233',
        specialization: Specialization.emergencyPhysician,
        previousExperience: 7,
      );

      doctor.updatePreviousExperience(15);
      expect(doctor.previousExperience, 15);

      expect(() => doctor.updatePreviousExperience(-1), throwsArgumentError);
      expect(() => doctor.updatePreviousExperience(60), throwsArgumentError);
    });

    test('Calculate age correctly', () {
      final doctor = Doctor(
        fullName: 'Dr. Sophia Kim',
        department: Department.radiology,
        gender: Gender.female,
        dateOfBirth: DateTime(1990, 12, 10),
        startWorkingDate: DateTime(2018, 3, 1),
        phoneNumber: '0945566778',
        email: 'sophia.kim@cityhospital.com',
        licenseNumber: 'LIC445566',
        specialization: Specialization.radiologist,
        previousExperience: 2,
      );

      final now = DateTime.now();
      int expectedAge = now.year - 1990;
      if (now.month < 12 || (now.month == 12 && now.day < 10)) expectedAge--;
      expect(doctor.calculateAge(), expectedAge);
    });

    
    test('Update start working date with validation', () {
      final doctor = Doctor(
        fullName: 'Dr. Emma Wilson',
        department: Department.general,
        gender: Gender.female,
        dateOfBirth: DateTime(1995, 4, 15),
        startWorkingDate: DateTime(2020, 6, 1),
        phoneNumber: '0981234567',
        email: 'emma.wilson@cityhospital.com',
        licenseNumber: 'LIC555666',
        specialization: Specialization.generalMedicine,
        previousExperience: 0,
      );

      doctor.updateStartWorkingDate(DateTime(2021, 1, 1));
      expect(doctor.startWorkingDate.year, 2021);

      expect(() => doctor.updateStartWorkingDate(DateTime(2015, 1, 1)), throwsArgumentError);
    });

    test('Update doctor date of birth with validation', () {
      final doctor = Doctor(
        fullName: 'Dr. Lucas Brown',
        department: Department.surgery,
        gender: Gender.male,
        dateOfBirth: DateTime(1980, 8, 20),
        startWorkingDate: DateTime(2005, 5, 1),
        phoneNumber: '0933445566',
        email: 'lucas.brown@cityhospital.com',
        licenseNumber: 'LIC223344',
        specialization: Specialization.surgeon,
        previousExperience: 0,
      );

      // Valid update
      final newDob = DateTime(1981, 1, 1);
      doctor.updateDateOfBirth(newDob);
      expect(doctor.dateOfBirth, newDob);

      // Too old → throws ArgumentError
      expect(
        () => doctor.updateDateOfBirth(DateTime(1920, 1, 1)),
        throwsArgumentError
      );

      // Too young → throws ArgumentError
      expect(
        () => doctor.updateDateOfBirth(DateTime(1990, 1, 1)),
        throwsArgumentError
      );
    });


    test('Gender, department, and specialization setters', () {
      final doctor = Doctor(
        fullName: 'Dr. Mia Chen',
        department: Department.general,
        gender: Gender.female,
        dateOfBirth: DateTime(1985, 2, 5),
        startWorkingDate: DateTime(2019, 6, 1),
        phoneNumber: '0967788990',
        email: 'mia.chen@cityhospital.com',
        licenseNumber: 'LIC998877',
        specialization: Specialization.generalMedicine,
        previousExperience: 5,
      );

      doctor.gender = Gender.male;
      doctor.department = Department.emergency;
      doctor.specialization = Specialization.emergencyPhysician;

      expect(doctor.gender, Gender.male);
      expect(doctor.department, Department.emergency);
      expect(doctor.specialization, Specialization.emergencyPhysician);
    });
  });
}
