// lib/data/models/case_model.dart
class CaseModel {
  final String id;
  final String doctorName;
  final String imageUrl;
  final String patientId;
  final String patientName;
  final String diseasePrediction;
  final double? confidence;
  final String doctorId;
  final String status;
  final DateTime createdAt;

  CaseModel({
    required this.id,
    required this.imageUrl,
    required this.patientId,
    required this.patientName,
    required this.diseasePrediction,
    this.confidence,
    required this.doctorId,
    required this.status,
    required this.createdAt,
    required this .doctorName
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      doctorName:doctorName,
      'imageUrl': imageUrl,
      'patientId': patientId,
      'patientName': patientName,
      'diseasePrediction': diseasePrediction,
      'confidence': confidence,
      'doctorId': doctorId,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory CaseModel.fromMap(Map<String, dynamic> map, String documentId) {
    return CaseModel(
      id: documentId,
      imageUrl: map['imageUrl'] ?? '',
      patientId: map['patientId'] ?? '',
      patientName: map['patientName'] ?? '',
      diseasePrediction: map['diseasePrediction'] ?? 'Pending Diagnosis',
      confidence: map['confidence'] == null ? null : (map['confidence'] as num).toDouble(),
      doctorId: map['doctorId'] ?? '',
      status: map['status'] ?? 'pending',
      createdAt: map['createdAt'] == null
          ? DateTime.now()
          : DateTime.tryParse(map['createdAt']) ?? DateTime.now(), doctorName: '',
    );
  }

  /// copyWith — مهم لتحديث نسخة من الـ model بسهولة
  CaseModel copyWith({
    String? imageUrl,
    String? patientId,
    String? patientName,
    String? diseasePrediction,
    double? confidence,
    String? doctorId,
    String? status,
    DateTime? createdAt,
  }) {
    return CaseModel(
      id: id,
      imageUrl: imageUrl ?? this.imageUrl,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      diseasePrediction: diseasePrediction ?? this.diseasePrediction,
      confidence: confidence ?? this.confidence,
      doctorId: doctorId ?? this.doctorId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt, doctorName: '',
    );
  }
}
