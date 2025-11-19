import 'package:flutter/material.dart';
import '../../../data/models/disease_model.dart';
import '../../../data/repositories/disease_repository.dart';
import '../medical_library/add_disease_screen.dart';

class ManageDiseasesScreen extends StatelessWidget {
  const ManageDiseasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = DiseaseRepository();

    return Scaffold(
      backgroundColor: const Color(0xFF0A2647),
      appBar: AppBar(
        title: const Text(
          'Manage Diseases',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF144272),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2C74B3),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditDiseaseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<DiseaseModel>>(
        stream: repo.streamDiseases(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No diseases yet',
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          final diseases = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: diseases.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final d = diseases[index];
              return _ManageDiseaseTile(disease: d);
            },
          );
        },
      ),
    );
  }
}

class _ManageDiseaseTile extends StatelessWidget {
  final DiseaseModel disease;
  final _repo = DiseaseRepository();

  _ManageDiseaseTile({required this.disease});

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Confirm delete'),
        content: Text('Are you sure you want to delete "${disease.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(c);
              try {
                await _repo.deleteDisease(disease.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Deleted successfully')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF), // بدل withOpacity
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x40FFFFFF)),
      ),
      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            disease.imageUrl,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          disease.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          disease.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.white70),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddEditDiseaseScreen(existing: disease),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete_forever, color: Colors.redAccent),
              onPressed: () => _confirmDelete(context),
            ),
          ],
        ),
      ),
    );
  }
}
