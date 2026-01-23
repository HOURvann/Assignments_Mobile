import 'package:flutter/material.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme - ដូច Login Screen)
  final Color bgColor = const Color(0xFF161E31);      // ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42);    // ផ្ទៃប្រអប់
  final Color accentColor = const Color(0xFF3B6AA0);  // ពណ៌ស៊ុម/Highlight
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      // Logic បន្ថែម៖ ឆែកមើលថា Password ទាំងពីរដូចគ្នាអត់?
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("ពាក្យសម្ងាត់ទាំងពីរមិនដូចគ្នាទេ"), backgroundColor: Colors.red),
        );
        return;
      }

      // ចុះឈ្មោះជោគជ័យ -> ចូល Home តែម្តង
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor, // ប្រើពណ៌ផ្ទៃងងឹត
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // ព្រួញត្រឡប់ក្រោយពណ៌ស
        iconTheme: IconThemeData(color: textColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("បង្កើតគណនី", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor)),
              const SizedBox(height: 10),
              Text("សូមបំពេញព័ត៌មានដើម្បីចុះឈ្មោះ", style: TextStyle(color: textColor.withOpacity(0.6))),
              const SizedBox(height: 30),

              // ឈ្មោះ
              _buildTextField(
                controller: _nameController,
                label: "ឈ្មោះពេញ",
                icon: Icons.person_outline,
                isObscure: false,
              ),
              const SizedBox(height: 20),

              // អ៊ីមែល
              _buildTextField(
                controller: _emailController,
                label: "អ៊ីមែល",
                icon: Icons.email_outlined,
                isObscure: false,
              ),
              const SizedBox(height: 20),

              // លេខសម្ងាត់
              _buildTextField(
                controller: _passwordController,
                label: "ពាក្យសម្ងាត់",
                icon: Icons.lock_outline,
                isObscure: true,
              ),
              const SizedBox(height: 20),

              // បញ្ជាក់លេខសម្ងាត់ (ថែមថ្មី)
              _buildTextField(
                controller: _confirmPasswordController,
                label: "បញ្ជាក់ពាក្យសម្ងាត់",
                icon: Icons.lock_outline,
                isObscure: true,
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade900,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                    shadowColor: Colors.blue.shade900.withOpacity(0.5),
                  ),
                  onPressed: _handleRegister,
                  child: const Text("ចុះឈ្មោះ", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget សម្រាប់បង្កើត Input Field ឱ្យស្អាតដូច Theme (ដូចនៅ Login)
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
        if (isObscure && value.length < 6) return 'យ៉ាងតិច ៦ ខ្ទង់';
        return null;
      },
    );
  }
}