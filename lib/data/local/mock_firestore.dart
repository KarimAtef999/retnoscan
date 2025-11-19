import 'package:retnoscan/data/models/disease_model.dart';
import 'package:retnoscan/data/models/case_model.dart';

/// ✅ Local Mock Firestore Repository (Offline version)
class MockFirestore {
  // Singleton instance
  static final MockFirestore _instance = MockFirestore._internal();
  factory MockFirestore() => _instance;
  MockFirestore._internal();

  // Local storage lists
  final List<DiseaseModel> _diseases = [];
  final List<CaseModel> _cases = [];

  /// 📍 Load default diseases (simulating Firestore data)
  void loadDefaultDiseases(List<DiseaseModel> defaultDiseases) {
    if (_diseases.isEmpty) _diseases.addAll(defaultDiseases);
  }

  /// 🧠 Get all diseases
  List<DiseaseModel> getAllDiseases() => List.unmodifiable(_diseases);

  /// ➕ Add new disease
  void addDisease(DiseaseModel disease) {
    _diseases.add(disease);
  }

  /// ❌ Delete disease
  void deleteDisease(String id) {
    _diseases.removeWhere((d) => d.id == id);
  }

  /// 🧾 Add new case (uploaded by patient)
  void uploadCase(CaseModel caseModel) {
    _cases.add(caseModel);
  }

  /// 👨‍⚕️ Get all cases for a specific doctor
  List<CaseModel> getDoctorCases(String doctorId) =>
      _cases.where((c) => c.doctorId == doctorId).toList();

  /// 🧍 Get all cases for a specific patient
  List<CaseModel> getPatientCases(String patientId) =>
      _cases.where((c) => c.patientId == patientId).toList();

  /// ✏️ Update case diagnosis
  void updateCaseDiagnosis(
      String caseId,
      String diagnosis,
      double? confidence,
      ) {
    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1) {
      final old = _cases[index];
      _cases[index] = old.copyWith(
        diseasePrediction: diagnosis,
        confidence: confidence,
        status: 'reviewed',
      );
    }
  }
}
