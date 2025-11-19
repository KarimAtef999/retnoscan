import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/disease_model.dart';
import '../../../data/repositories/disease_repository.dart';

class AddEditDiseaseScreen extends StatefulWidget {
  final DiseaseModel? existing;
  const AddEditDiseaseScreen({super.key, this.existing});

  @override
  State<AddEditDiseaseScreen> createState() => _AddEditDiseaseScreenState();
}

class _AddEditDiseaseScreenState extends State<AddEditDiseaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _repo = DiseaseRepository();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final causesController = TextEditingController();
  final imageUrlController = TextEditingController();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.existing != null) {
      nameController.text = widget.existing!.name;
      descriptionController.text = widget.existing!.description;
      causesController.text = widget.existing!.causes;
      imageUrlController.text = widget.existing!.imageUrl;
    }
  }

  Future<void> _saveDisease() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final newDisease = DiseaseModel(
      id: widget.existing?.id ?? FirebaseFirestore.instance.collection('diseases').doc().id,
      name: nameController.text.trim(),
      description: descriptionController.text.trim(),
      causes: causesController.text.trim(),
      imageUrl: imageUrlController.text.trim(),
    );

    try {
      if (widget.existing == null) {
        await _repo.addDisease(newDisease);
      } else {
        await _repo.updateDisease(widget.existing!.id, newDisease);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Disease saved successfully')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2647),
      appBar: AppBar(
        title: Text(widget.existing == null ? 'Add Disease' : 'Edit Disease'),
        backgroundColor: const Color(0xFF144272),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildField(nameController, 'Disease Name', Icons.medical_information),
              const SizedBox(height: 15),
              _buildField(causesController, 'Causes', Icons.warning_amber_rounded, maxLines: 3),
              const SizedBox(height: 15),
              _buildField(descriptionController, 'Description', Icons.description, maxLines: 5),
              const SizedBox(height: 15),
              _buildField(imageUrlController, 'Image URL', Icons.image),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2C74B3),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: _isSaving ? null : _saveDisease,
                child: _isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                  widget.existing == null ? 'Add Disease' : 'Save Changes',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, IconData icon, {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
      style: const TextStyle(color: Colors.white),
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white30),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white30),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
