import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:retnoscan/presentation/screens/patient/patient_history_screen.dart';
import 'package:retnoscan/presentation/screens/patient/upload_oct_screen.dart';
import 'package:retnoscan/presentation/screens/profile/profile_screen.dart';
import 'package:retnoscan/presentation/screens/medical_library/medical_library_screen.dart';

import '../../widgets/buttons/custom_bottom_navbar.dart';


class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({super.key});

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  int _currentIndex = 0;
  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildHome(context),
      PatientHistoryScreen(patientId: user?.uid ?? ''),
      const ProfileScreen(isDoctor: false,),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: screens[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        isDoctor: false,
      ),
    );
  }

  Widget _buildHome(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome to RetnoScan 👁️",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF144272),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "How can we help you today?",
              style: TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 25),

            // 🔹 New Diagnosis card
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
                  color: const Color(0xFF144272),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  children: const [
                    Icon(Icons.analytics_rounded,
                        color: Colors.white, size: 34),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "New Diagnosis",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Automatic eye disease analysis",
                            style: TextStyle(
                                color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        color: Colors.white70, size: 16),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 35),
            const Text(
              "Other Services",
              style: TextStyle(
                  color: Color(0xFF144272),
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            _serviceCard(
              icon: Icons.history_rounded,
              title: "Medical History",
              color: const Color(0xFF2C74B3),
              onTap: () {
                setState(() => _currentIndex = 1);
              },
            ),
            const SizedBox(height: 10),
            _serviceCard(
              icon: Icons.menu_book_rounded,
              title: "Medical Library",
              color: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const MedicalLibraryScreen(isDoctor: false,)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: color.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
        child: Row(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: Colors.black38, size: 16),
          ],
        ),
      ),
    );
  }
}
