import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/case_model.dart';

class CaseRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// 🧾 Upload new case (by patient)
  Future<void> uploadCase({
    required String imageUrl,
    required String patientId,
    required String patientName,
  }) async {
    final docRef = _firestore.collection('cases').doc();

    final caseModel = CaseModel(
      id: docRef.id,
      imageUrl: imageUrl,
      patientId: patientId,
      patientName: patientName,
      diseasePrediction: 'Pending Diagnosis',
      confidence: 0.0,
      createdAt: DateTime.now(),
      doctorId: '',
      doctorName: '',
      status: 'pending',
    );

    await docRef.set(caseModel.toMap());
  }

  /// 👨‍⚕️ Stream: cases reviewed or assigned to a specific doctor
  Stream<List<CaseModel>> streamDoctorCases(String doctorId) {
    return _firestore
        .collection('cases')
        .where('doctorId', isEqualTo: doctorId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((d) => CaseModel.fromMap(d.data(), d.id)).toList());
  }

  /// 🧍 Stream: cases uploaded by a specific patient
  Stream<List<CaseModel>> streamPatientCases(String patientId) {
    return _firestore
        .collection('cases')
        .where('patientId', isEqualTo: patientId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((d) => CaseModel.fromMap(d.data(), d.id)).toList());
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/case_model.dart';
//
// class CaseRepository {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   /// 🩺 Upload new case by patient
//   Future<void> uploadCase({
//     required String imageUrl,
//     required String patientId,
//     required String patientName,
//   }) async {
//     await _firestore.collection('cases').add({
//       'patientId': patientId,
//       'patientName': patientName,
//       'doctorId': '',
//       'doctorName': '',
//       'imageUrl': imageUrl,
//       'diseasePrediction': 'Pending Diagnosis',
//       'confidence': null,
//       'notes': '',
//       'status': 'pending',
//       'createdAt': DateTime.now(),
//     });
//   }
//
//   /// 👨‍⚕️ Update case diagnosis by doctor
//   Future<void> updateCaseDiagnosis({
//     required String caseId,
//     required String doctorId,
//     required String doctorName,
//     required String diagnosis,
//     double? confidence,
//     String? notes,
//   }) async {
//     await _firestore.collection('cases').doc(caseId).update({
//       'doctorId': doctorId,
//       'doctorName': doctorName,
//       'diseasePrediction': diagnosis,
//       'confidence': confidence,
//       'notes': notes ?? '',
//       'status': 'reviewed',
//     });
//   }
//
//   /// 📊 Get cases uploaded by a specific patient
//   Stream<List<CaseModel>> streamPatientCases(String patientId) {
//     return _firestore
//         .collection('cases')
//         .where('patientId', isEqualTo: patientId)
//         .orderBy('createdAt', descending: true)
//         .snapshots()
//         .map(
//           (snapshot) => snapshot.docs
//           .map((doc) => CaseModel.fromMap(doc.data(), doc.id))
//           .toList(),
//     );
//   }
//
//   /// 👨‍⚕️ Get cases reviewed by a specific doctor
//   Stream<List<CaseModel>> streamDoctorCases(String doctorId) {
//     return _firestore
//         .collection('cases')
//         .where('doctorId', isEqualTo: doctorId)
//         .orderBy('createdAt', descending: true)
//         .snapshots()
//         .map(
//           (snapshot) => snapshot.docs
//           .map((doc) => CaseModel.fromMap(doc.data(), doc.id))
//           .toList(),
//     );
//   }
// }
