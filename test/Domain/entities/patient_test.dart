import 'package:test/test.dart';
import 'package:hospital/domain/entities/patient.dart';

void main() {
  group('Patient Class Tests', () {
    test('Create a patient and check initial values', () {
      final patient = Patient(
        fullName: 'Sophia Martinez',
        dateOfBirth: DateTime(1995, 8, 23),
        gender: Gender.female,
        phoneNumber: '0987654321',
      );

      expect(patient.patientId.startsWith('P'), true);
      expect(patient.fullName, 'Sophia Martinez');
      expect(patient.gender, Gender.female);
      expect(patient.phoneNumber, '0987654321');
      expect(patient.calculateAge(), DateTime.now().year - 1995 - 
        ((DateTime.now().month < 8 || (DateTime.now().month == 8 && DateTime.now().day < 23)) ? 1 : 0));
    });

    test('Update patient name', () {
      final patient = Patient(
        fullName: 'Liam Nguyen',
        dateOfBirth: DateTime(2000, 2, 14),
        gender: Gender.male,
        phoneNumber: '0912345678',
      );

      patient.updateName('Liam Tran');
      expect(patient.fullName, 'Liam Tran');

      expect(() => patient.updateName(''), throwsArgumentError);
    });

    test('Update phone number', () {
      final patient = Patient(
        fullName: 'Emma Wilson',
        dateOfBirth: DateTime(1988, 11, 3),
        gender: Gender.female,
        phoneNumber: '0998877665',
      );

      patient.updatePhoneNumber('0991122334');
      expect(patient.phoneNumber, '0991122334');

      expect(() => patient.updatePhoneNumber(''), throwsArgumentError);
    });

    test('Update date of birth with valid and invalid ages', () {
      final patient = Patient(
        fullName: 'Oliver Kim',
        dateOfBirth: DateTime(1990, 5, 12),
        gender: Gender.male,
        phoneNumber: '0977112233',
      );

      // valid update
      patient.updateDateOfBirth(DateTime(1985, 7, 20));
      expect(patient.dateOfBirth.year, 1985);

      // invalid update (future date)
      expect(() => patient.updateDateOfBirth(DateTime(2026, 1, 1)), throwsArgumentError);

      // invalid update (age > 100)
      expect(() => patient.updateDateOfBirth(DateTime(1900, 1, 1)), throwsArgumentError);
    });

    test('Gender setter', () {
      final patient = Patient(
        fullName: 'Isabella Lopez',
        dateOfBirth: DateTime(2002, 12, 5),
        gender: Gender.female,
        phoneNumber: '0965544332',
      );

      patient.gender = Gender.male;
      expect(patient.gender, Gender.male);
    });

    test('Patient.fromStorage maintains id', () {
      final patient = Patient.fromStorage(
        patientId: 'P999',
        fullName: 'Noah Park',
        dateOfBirth: DateTime(1999, 9, 9),
        gender: Gender.male,
        phoneNumber: '0956677889',
      );

      expect(patient.patientId, 'P999');
      expect(patient.fullName, 'Noah Park');
    });

    test('Update ID counter', () {
      Patient.updateIdCounter(50);
      final patient = Patient(
        fullName: 'Mia Chen',
        dateOfBirth: DateTime(1997, 4, 17),
        gender: Gender.female,
        phoneNumber: '0945566778',
      );

      expect(int.parse(patient.patientId.substring(1)) >= 50, true);
    });
  });
}
