import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:retnoscan/presentation/screens/profile/profile_screen.dart';
import 'package:retnoscan/presentation/screens/medical_library/medical_library_screen.dart';
import 'package:retnoscan/presentation/screens/doctor/manage_diseases_screen.dart';
import 'package:retnoscan/presentation/screens/patient/upload_oct_screen.dart';

import '../../widgets/buttons/custom_bottom_navbar.dart';


class DoctorHomeScreen extends StatefulWidget {
  const DoctorHomeScreen({super.key});

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final user = FirebaseAuth.instance.currentUser;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildHome(context),
      const Center(
        child: Text(
          "Reports Section (Doctor)",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      ),
      const ProfileScreen(isDoctor: true),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: screens[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        isDoctor: true,
      ),
    );
  }

  Widget _buildHome(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome, Doctor 👨‍⚕️",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF144272),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "What would you like to do today?",
                  style: TextStyle(fontSize: 15, color: Colors.black54),
                ),
                const SizedBox(height: 25),

                // 🔹 Upload OCT Image
                _mainCard(
                  icon: Icons.upload_file_rounded,
                  title: "Upload OCT Image",
                  subtitle: "Analyze and link patient diagnosis",
                  onTap: () {
                    _navigateWithTransition(
                      context,
                      const UploadOctScreen(
                          patientId: '', patientName: ''),
                    );
                  },
                ),

                const SizedBox(height: 35),
                const Text(
                  "Doctor Tools",
                  style: TextStyle(
                    color: Color(0xFF144272),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                _serviceCard(
                  icon: Icons.description_rounded,
                  title: "View Reports",
                  color: const Color(0xFF2C74B3),
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                const SizedBox(height: 10),
                _serviceCard(
                  icon: Icons.menu_book_rounded,
                  title: "Medical Library",
                  color: Colors.teal,
                  onTap: () {
                    _navigateWithTransition(
                      context,
                      const MedicalLibraryScreen(isDoctor: true),
                    );
                  },
                ),
                const SizedBox(height: 10),
                _serviceCard(
                  icon: Icons.manage_accounts_rounded,
                  title: "Manage Diseases",
                  color: Colors.deepPurple,
                  onTap: () {
                    _navigateWithTransition(
                      context,
                      const ManageDiseasesScreen(),
                    );
                  },
                ),
                const SizedBox(height: 10),
                _serviceCard(
                  icon: Icons.people_alt_rounded,
                  title: "Patient Records",
                  color: Colors.orange,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                        Text("Patient records feature coming soon!"),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _mainCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: 1.0,
        duration: const Duration(milliseconds: 300),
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
            children: [
              Icon(icon, color: Colors.white, size: 34),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios,
                  color: Colors.white70, size: 16),
            ],
          ),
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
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
        padding:
        const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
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
                  fontSize: 16,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: Colors.black38, size: 16),
          ],
        ),
      ),
    );
  }

  void _navigateWithTransition(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, animation, __) =>
            FadeTransition(opacity: animation, child: screen),
      ),
    );
  }
}
