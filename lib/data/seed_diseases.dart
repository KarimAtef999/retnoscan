import 'package:cloud_firestore/cloud_firestore.dart';
import 'models/disease_model.dart';

/// 🚀 Upload predefined diseases to Firestore (one-time setup)
Future<void> uploadDiseasesToFirestore() async {
  final firestore = FirebaseFirestore.instance;
  print('🚀 Uploading default diseases to Firestore...');

  for (final disease in defaultDiseases) {
    await firestore.collection('diseases').doc(disease.id).set(disease.toMap());
    print('✅ Uploaded: ${disease.name}');
  }

  print('🎉 All diseases uploaded successfully!');
}
