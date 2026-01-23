import 'package:flutter/material.dart';
import 'home_screen.dart'; // ត្រូវប្រាកដថាបាន import home_screen

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme)
  final Color bgColor = const Color(0xFF161E31);      // ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42);    // ផ្ទៃប្រអប់
  final Color accentColor = const Color(0xFF3B6AA0);  // ពណ៌ស៊ុម/Highlight
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  void _handleSavePassword() {
    if (_formKey.currentState!.validate()) {
      // បិទផ្ទាំងទាំងអស់មុនៗ ហើយចូលទៅ Home Screen តែម្តង
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("ប្តូរលេខសម្ងាត់ជោគជ័យ!"),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor, // ប្រើពណ៌ផ្ទៃងងឹត
      appBar: AppBar(
        title: Text("បង្កើតពាក្យសម្ងាត់ថ្មី", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Icon សោរ (រចនាបែប Neon Glow)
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
                child: Icon(Icons.lock_reset_rounded, size: 60, color: textColor),
              ),

              const SizedBox(height: 40),

              // លេខសម្ងាត់ថ្មី
              _buildTextField(
                controller: _newPassController,
                label: "ពាក្យសម្ងាត់ថ្មី",
                icon: Icons.lock_outline,
                isObscure: true,
                validator: (value) {
                  if (value == null || value.length < 6) return 'យ៉ាងតិច ៦ ខ្ទង់';
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // បញ្ជាក់លេខសម្ងាត់
              _buildTextField(
                controller: _confirmPassController,
                label: "បញ្ជាក់ពាក្យសម្ងាត់",
                icon: Icons.check_circle_outline,
                isObscure: true,
                validator: (value) {
                  if (value != _newPassController.text) return 'ពាក្យសម្ងាត់មិនដូចគ្នាទេ';
                  return null;
                },
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700, // ពណ៌បៃតងសម្រាប់ប៊ូតុង Success
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                    shadowColor: Colors.green.withOpacity(0.4),
                  ),
                  onPressed: _handleSavePassword,
                  child: const Text("រក្សាទុក & ចូលប្រើប្រាស់", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget សម្រាប់បង្កើត Input Field (ដូច Login/Register)
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isObscure,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      style: TextStyle(color: textColor),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: textColor.withOpacity(0.5)),
        prefixIcon: Icon(icon, color: accentColor),
        filled: true,
        fillColor: cardColor,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: accentColor.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: accentColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
      validator: validator,
    );
  }
}