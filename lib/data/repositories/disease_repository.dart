import 'dart:async';
import '../models/disease_model.dart';
import '../local/mock_firestore.dart';

class DiseaseRepository {
  final MockFirestore firestore = MockFirestore();

  /// 🧠 Get diseases as Stream (for UI updates)
  Stream<List<DiseaseModel>> streamDiseases() async* {
    // هنا بنحاكي Firestore Stream بتحديث دوري (كل ثانية)
    while (true) {
      await Future.delayed(const Duration(seconds: 1));
      yield firestore.getAllDiseases();
    }
  }

  /// ➕ Add new disease
  Future<void> addDisease(DiseaseModel disease) async {
    firestore.addDisease(disease);
  }

  /// ❌ Delete disease
  Future<void> deleteDisease(String id) async {
    firestore.deleteDisease(id);
  }
  /// 🖊️ Update an existing disease
  Future<void> updateDisease(String id, DiseaseModel updatedDisease) async {
    final diseases = firestore.getAllDiseases();
    final index = diseases.indexWhere((d) => d.id == id);
    if (index != -1) {
      // Delete the old entry and add the updated one
      firestore.deleteDisease(id);
      firestore.addDisease(updatedDisease);
    }
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/disease_model.dart';
//
// class DiseaseRepository {
//   final _firestore = FirebaseFirestore.instance;
//
//   /// Stream all diseases in real-time
//   Stream<List<DiseaseModel>> streamDiseases() {
//     return _firestore.collection('diseases').snapshots().map((snapshot) {
//       return snapshot.docs.map((doc) {
//         return DiseaseModel.fromMap(doc.data(), doc.id);
//       }).toList();
//     });
//   }
//
//   /// Add a new disease
//   Future<void> addDisease(DiseaseModel disease) async {
//     await _firestore.collection('diseases').add(disease.toMap());
//   }
//
//   /// Update existing disease
//   Future<void> updateDisease(String id, DiseaseModel disease) async {
//     await _firestore.collection('diseases').doc(id).update(disease.toMap());
//   }
//
//   /// Delete disease
//   Future<void> deleteDisease(String id) async {
//     await _firestore.collection('diseases').doc(id).delete();
//   }
// }