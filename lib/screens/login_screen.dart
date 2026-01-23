import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme - ដូច Home Screen)
  final Color bgColor = const Color(0xFF161E31);      // ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42);    // ផ្ទៃប្រអប់
  final Color accentColor = const Color(0xFF3B6AA0);  // ពណ៌ស៊ុម/Highlight
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor, // ប្រើពណ៌ផ្ទៃងងឹត
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                // Logo ឬ Icon
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cardColor,
                      border: Border.all(color: accentColor, width: 2),
                      boxShadow: [
                        BoxShadow(color: accentColor.withOpacity(0.3), blurRadius: 20, spreadRadius: 1)
                      ]
                  ),
                  child: Icon(Icons.lock_person_rounded, size: 60, color: textColor),
                ),

                const SizedBox(height: 30),

                Text(
                  "សូមស្វាគមន៍មកកាន់\nកម្មវិធីរៀនច្បាប់ចរាចរណ៍",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor),
                ),

                const SizedBox(height: 10),
                Text("ចូលប្រើប្រាស់ដើម្បីចាប់ផ្តើម", style: TextStyle(color: textColor.withOpacity(0.6))),

                const SizedBox(height: 40),

                // ប្រអប់ Email
                _buildTextField(
                  controller: _emailController,
                  label: "អ៊ីមែល",
                  icon: Icons.email_outlined,
                  isObscure: false,
                ),

                const SizedBox(height: 20),

                // ប្រអប់ Password
                _buildTextField(
                  controller: _passwordController,
                  label: "ពាក្យសម្ងាត់",
                  icon: Icons.lock_outline,
                  isObscure: true,
                ),

                const SizedBox(height: 10),

                // ភ្លេចលេខសម្ងាត់
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                      );
                    },
                    child: Text("ភ្លេចពាក្យសម្ងាត់?", style: TextStyle(color: accentColor)),
                  ),
                ),

                const SizedBox(height: 30),

                // ប៊ូតុង Login
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade900, // ឬប្រើ accentColor ក៏បាន
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 5,
                      shadowColor: Colors.blue.shade900.withOpacity(0.5),
                    ),
                    onPressed: _handleLogin,
                    child: const Text("ចូលប្រើប្រាស់", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),

                const SizedBox(height: 40),

                // ប៊ូតុងទៅចុះឈ្មោះ
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("មិនទាន់មានគណនី? ", style: TextStyle(color: textColor.withOpacity(0.7))),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                      },
                      child: Text(
                        "ចុះឈ្មោះ",
                        style: TextStyle(color: Colors.blueAccent.shade100, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget សម្រាប់បង្កើត Input Field ឱ្យស្អាតដូច Theme
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isObscure,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      style: TextStyle(color: textColor), // ពណ៌អក្សរពេលវាយ
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: textColor.withOpacity(0.5)),
        prefixIcon: Icon(icon, color: accentColor),
        filled: true,
        fillColor: cardColor, // ពណ៌ផ្ទៃប្រអប់

        // ស៊ុមពេលធម្មតា
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: accentColor.withOpacity(0.3)),
        ),

        // ស៊ុមពេលចុចវាយ
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: accentColor, width: 1.5),
        ),

        // ស៊ុមពេលមាន Error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'សូមបំពេញ$label';
        return null;
      },
    );
  }
}