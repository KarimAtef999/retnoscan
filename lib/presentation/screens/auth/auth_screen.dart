import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_text.dart';
import '../doctor/doctor_home_screen.dart';
import '../patient/patient_home_screen.dart';

// ---------------------------------------------
// Auth Screen with Login & Register in one page
// ---------------------------------------------
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _isLogin = false;
  String _selectedRole = 'patient';
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    // 🔄 Listen to changes in auth state
    ref.listen(authProvider, (previous, next) {
      if (next is AsyncError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.toString())),
        );
      } else if (next is AsyncData && next.value != null) {
        // ✅ Navigate user based on role
        if (_selectedRole == 'doctor') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DoctorHomeScreen()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const PatientHomeScreen()),
          );
        }
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF0A2647),
              Color(0xFF144272),
              Color(0xFF2C74B3),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: CustomText(
                            text: _isLogin
                                ? 'Welcome Back '
                                : 'Create Account ',
                            style: AppTextStyles.heading.copyWith(
                              fontSize: 26,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),

                        if (!_isLogin)
                          TextFormField(
                            controller: nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your full name';
                              }
                              return null;
                            },
                            decoration:
                            _inputDecoration('Full Name', Icons.person),
                          ),
                        const SizedBox(height: 15),

                        TextFormField(
                          controller: emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            } else if (!RegExp(
                                r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
                                .hasMatch(value)) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                          decoration: _inputDecoration(
                              'Email', Icons.email_outlined),
                        ),
                        const SizedBox(height: 15),

                        TextFormField(
                          controller: passwordController,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            } else if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                          decoration: _inputDecoration(
                              'Password', Icons.lock_outline),
                        ),
                        const SizedBox(height: 15),

                        if (!_isLogin)
                          DropdownButtonFormField<String>(
                            value: _selectedRole,
                            dropdownColor: Colors.white,
                            decoration: const InputDecoration(
                              filled: true,
                              fillColor: Colors.white24,
                              labelText: 'Select Role',
                              labelStyle: TextStyle(color: Colors.white70),
                              prefixIcon: Icon(Icons.account_circle,
                                  color: Colors.white70),
                            ),
                            items: const [
                              DropdownMenuItem(
                                  value: 'patient', child: Text('Patient')),
                              DropdownMenuItem(
                                  value: 'doctor', child: Text('Doctor')),
                            ],
                            onChanged: (value) =>
                                setState(() => _selectedRole = value!),
                          ),
                        const SizedBox(height: 30),

                        Center(
                          child: authState.isLoading
                              ? const CircularProgressIndicator(
                              color: Colors.white)
                              : _GlassButton(
                            text: _isLogin ? 'Login' : 'Register',
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final auth =
                                ref.read(authProvider.notifier);
                                if (_isLogin) {
                                  await auth.loginUser(
                                    email:
                                    emailController.text.trim(),
                                    password:
                                    passwordController.text.trim(),
                                  );
                                } else {
                                  await auth.registerUser(
                                    name: nameController.text.trim(),
                                    email:
                                    emailController.text.trim(),
                                    password:
                                    passwordController.text.trim(),
                                    role: _selectedRole,
                                  );
                                }
                              }
                            },
                          ),
                        ),

                        const SizedBox(height: 20),

                        Center(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _isLogin = !_isLogin),
                            child: Text(
                              _isLogin
                                  ? "Don't have an account? Register"
                                  : "Already have an account? Login",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      filled: true,
      fillColor: Colors.white24,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.white38),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.white),
      ),
      errorStyle: const TextStyle(color: Colors.redAccent),
    );
  }
}

// ---------------------------------------------
// Reusable Glass Button
// ---------------------------------------------
class _GlassButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const _GlassButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2C74B3),
            Color(0xFF144272),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}
