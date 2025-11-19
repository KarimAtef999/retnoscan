import 'package:flutter/material.dart';
import '../../../data/models/disease_model.dart';

import '../patient/upload_oct_screen.dart';

class DiseaseDetailScreen extends StatefulWidget {
  final DiseaseModel disease;

  const DiseaseDetailScreen({super.key, required this.disease});

  @override
  State<DiseaseDetailScreen> createState() => _DiseaseDetailScreenState();
}

class _DiseaseDetailScreenState extends State<DiseaseDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  double _scale = 1.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final offset = _scrollController.offset;
      setState(() {
        _scale = (1 - (offset / 300)).clamp(0.8, 1.0);
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disease = widget.disease;

    return Stack(
      children: [
        const _GradientBackground(), // 🌈 Background Layer
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: Text(
              disease.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          body: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🖼️ Adaptive Image Section
                LayoutBuilder(
                  builder: (context, constraints) {
                    final containerHeight = constraints.maxWidth * 0.6;
                    return Container(
                      height: containerHeight,
                      width: double.infinity,
                      
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(

                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                        gradient: const LinearGradient(
                          colors: [Color(0xFF205295), Color(0xFF144272)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: FittedBox(
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        child: Image.asset(
                          disease.imageUrl,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey[300],
                            height: containerHeight,
                            width: double.infinity,
                            child: const Icon(Icons.broken_image,
                                color: Colors.grey, size: 70),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 25),

                // 🩺 Animated Title
                Center(
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 300),
                    scale: _scale,
                    child: Text(
                      disease.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.3,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(1, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // 📘 About Section
                const Text(
                  "About the Disease",
                  style: TextStyle(
                    color: Color(0xFFE8F0FE),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  disease.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 25),

                // ⚕️ Causes Section
                const Text(
                  "Causes",
                  style: TextStyle(
                    color: Color(0xFFE8F0FE),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  disease.causes,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 30),

                // 💡 Advice Box
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const UploadOctScreen(patientId: '', patientName: '',)),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF205295).withOpacity(0.5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Icon(Icons.lightbulb_rounded,
                            color: Colors.amber, size: 28),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'If you are experiencing any of these symptoms, perform an OCT scan and upload the image in the app to check your retinal health.',
                            style: TextStyle(
                              color: Color(0xFF0A2647),
                              fontSize: 15.5,
                              height: 1.6,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _GradientBackground extends StatelessWidget {
  const _GradientBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF2C74B3),
            Color(0xFF144272),
            Color(0xFF0A2647),


          ],
        ),
      ),
    );
  }
}
