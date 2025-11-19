import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/repositories/case_repository.dart';

class UploadOctScreen extends StatefulWidget {
  final String patientId;
  final String patientName;

  const UploadOctScreen({
    super.key,
    required this.patientId,
    required this.patientName,
  });

  @override
  State<UploadOctScreen> createState() => _UploadOctScreenState();
}

class _UploadOctScreenState extends State<UploadOctScreen> {
  File? _imageFile;
  bool _isUploading = false;
  final picker = ImagePicker();
  final _repo = CaseRepository();

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _imageFile = File(picked.path));
    }
  }

  Future<void> _uploadCase() async {
    if (_imageFile == null) return;
    setState(() => _isUploading = true);

    try {
      // 🔹 لو عندك Firebase Storage
      // final imageUrl = await uploadImageToStorage(_imageFile!);

      // 🔹 مؤقتًا (قبل ما تفعل Storage)
      final imageUrl = "https://via.placeholder.com/200";

      await _repo.uploadCase(
        imageUrl: imageUrl,
        patientId: widget.patientId,
        patientName: widget.patientName,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Case uploaded successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
    } finally {
      setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.white,//Color(0xFF0A2647),
      appBar: AppBar(
        title: const Text('Upload OCT Scan'),
        backgroundColor: const Color(0xFF144272),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _imageFile == null
                  ? const Icon(Icons.image, color: Colors.white38, size: 100)
                  : ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(
                  _imageFile!,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.photo_library),
                label: const Text("Choose OCT Image"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2C74B3),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              if (_isUploading)
                const CircularProgressIndicator(color: Colors.white)
              else
                ElevatedButton.icon(
                  onPressed: _uploadCase,
                  icon: const Icon(Icons.cloud_upload),
                  label: const Text("Upload Now"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
