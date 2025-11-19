import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/disease_model.dart';
import 'disease_detail_screen.dart';
import 'add_disease_screen.dart';

class MedicalLibraryScreen extends StatelessWidget {
  final bool isDoctor;

  const MedicalLibraryScreen({super.key, required this.isDoctor});

  Stream<List<DiseaseModel>> getDiseases() {
    return FirebaseFirestore.instance
        .collection('diseases')
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => DiseaseModel.fromMap(doc.data(), doc.id))
        .toList());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0A2647),
      appBar: AppBar(
        title: const Text("Medical Library", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF144272),
        centerTitle: true,
      ),
      floatingActionButton: isDoctor
          ? FloatingActionButton(
        backgroundColor: const Color(0xFF2C74B3),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditDiseaseScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      )
          : null,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.04),
          child: StreamBuilder<List<DiseaseModel>>(
            stream: getDiseases(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Colors.white));
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text(
                    "No diseases found.",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                );
              }

              final diseases = snapshot.data!;
              return LayoutBuilder(
                builder: (context, constraints) {

                  final isWide = constraints.maxWidth > 600;

                  return GridView.builder(
                    itemCount: diseases.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isWide ? 2 : 1,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: isWide ? 2.8 : 2.5,
                    ),
                    itemBuilder: (context, index) {
                      final disease = diseases[index];
                      return _DiseaseCard(disease: disease, isWide: isWide);
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DiseaseCard extends StatelessWidget {
  final DiseaseModel disease;
  final bool isWide;

  const _DiseaseCard({required this.disease, required this.isWide});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DiseaseDetailScreen(disease: disease)),
      ),
      child: Container(
        height: isWide ? size.width * 0.25 : size.width * 0.45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // 🖼️ Display local or network image dynamically
            Positioned.fill(
              child: disease.imageUrl.startsWith('assets/')
                  ? Image.asset(
                disease.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.white10,
                  child: const Icon(Icons.broken_image,
                      color: Colors.white54, size: 50),
                ),
              )
                  : Image.network(
                disease.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.white10,
                  child: const Icon(Icons.broken_image,
                      color: Colors.white54, size: 50),
                ),
              ),
            ),

            // 🩺 Disease Name Overlay
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
              child: Text(
                disease.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: isWide ? 18 : 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


