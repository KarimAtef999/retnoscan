import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientHistoryScreen extends StatelessWidget {
  final String patientId; // بنجيبها من ال auth

  const PatientHistoryScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final casesRef = FirebaseFirestore.instance
        .collection('cases')
        .where('patientId', isEqualTo: patientId)
        .orderBy('createdAt', descending: true);

    return Scaffold(
      backgroundColor: const Color(0xFF0A2647),
      appBar: AppBar(
        title: const Text('Your Medical History', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF144272),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: casesRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('No previous scans found', style: TextStyle(color: Colors.white70)),
            );
          }

          final cases = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cases.length,
            itemBuilder: (context, index) {
              final data = cases[index].data() as Map<String, dynamic>;
              final imageUrl = data['imageUrl'] ?? '';
              final disease = data['diseasePrediction'] ?? 'Not diagnosed yet';
              final doctorName = data['doctorName'] ?? 'Unknown Doctor';
              final createdAt = data['createdAt'] ?? '';

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white24),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      imageUrl,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.image, color: Colors.white70),
                    ),
                  ),
                  title: Text(
                    disease,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      'Doctor: $doctorName\nDate: $createdAt',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                  onTap: () {
                    _showDetailsDialog(context, disease, imageUrl, doctorName, createdAt);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showDetailsDialog(
      BuildContext context,
      String disease,
      String imageUrl,
      String doctorName,
      String createdAt,
      ) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFF144272),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 60, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  disease,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Doctor: $doctorName',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 6),
                Text(
                  'Date: $createdAt',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 16),
                const Text(
                  '💡 If you notice any change in your vision or new symptoms, you should repeat your OCT scan and consult your doctor.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 14, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
