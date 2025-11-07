import 'package:test/test.dart';
import 'package:hospital/domain/entities/medical_record.dart';

void main() {
  group('MedicalRecord Class Tests', () {
    test('Create a medical record and check initial values', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Flu',
        treatment: 'Rest and hydration',
        medicines: ['Paracetamol', 'Vitamin C'],
        notes: 'Patient recovering well',
      );

      expect(record.medicalRecordId, 'M1');
      expect(record.date, DateTime(2025, 11, 6));
      expect(record.diagnosis, 'Flu');
      expect(record.treatment, 'Rest and hydration');
      expect(record.medicines.length, 2);
      expect(record.notes, 'Patient recovering well');
    });

    test('Create a medical record without notes', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Cold',
        treatment: 'Rest',
        medicines: ['Cough syrup'],
      );

      expect(record.notes, 'N/A'); 
    });

    test('Update notes', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Cold',
        treatment: 'Rest',
        medicines: ['Cough syrup'],
        notes: 'Initial note',
      );

      record.notes = 'Updated note';
      expect(record.notes, 'Updated note');

      record.notes = '';
      expect(record.notes, 'N/A'); // empty notes converts to default
    });

    test('Add a new medicine', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Flu',
        treatment: 'Rest',
        medicines: ['Paracetamol'],
      );

      record.addNewMedicine('Vitamin C');
      expect(record.medicines.length, 2);
      expect(record.medicines.contains('Vitamin C'), true);

      record.addNewMedicine('   '); // invalid empty medicine, should not add
      expect(record.medicines.length, 2);
    });

    test('Update medicines', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Flu',
        treatment: 'Rest',
        medicines: ['Paracetamol'],
      );

      record.updateNewMedicines(['Vitamin C', 'Ibuprofen']);
      expect(record.medicines.length, 2);
      expect(record.medicines, ['Vitamin C', 'Ibuprofen']);

      expect(() => record.updateNewMedicines([]), throwsException);
      expect(() => record.updateNewMedicines(['Valid', '']), throwsException);
    });

    test('Remove medicine', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Flu',
        treatment: 'Rest',
        medicines: ['Paracetamol', 'Vitamin C'],
      );

      record.removeMedicine('Paracetamol');
      expect(record.medicines.contains('Paracetamol'), false);
      expect(record.medicines.length, 1);

      record.removeMedicine('Nonexistent'); // nothing happens
      expect(record.medicines.length, 1);
    });

    test('Update diagnosis and treatment', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Flu',
        treatment: 'Rest',
        medicines: ['Paracetamol'],
      );

      record.updateNewDiagnosis('Cold');
      expect(record.diagnosis, 'Cold');
      expect(() => record.updateNewDiagnosis(''), throwsException);

      record.updateNewTreatment('Hydration');
      expect(record.treatment, 'Hydration');
      expect(() => record.updateNewTreatment('   '), throwsException);
    });

    test('Update date', () {
      final record = MedicalRecord(
        date: DateTime(2025, 11, 6),
        diagnosis: 'Flu',
        treatment: 'Rest',
        medicines: ['Paracetamol'],
      );

      record.date = DateTime(2025, 11, 7);
      expect(record.date, DateTime(2025, 11, 7));
    });

    
  });
}
