import 'package:flutter/material.dart';
import 'otp_screen.dart'; // ត្រូវប្រាកដថាមាន file នេះ

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme - ដូច Login & Register)
  final Color bgColor = const Color(0xFF161E31);      // ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42);    // ផ្ទៃប្រអប់
  final Color accentColor = const Color(0xFF3B6AA0);  // ពណ៌ស៊ុម/Highlight
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  void _handleSendEmail() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(email: _emailController.text),
        ),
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
              Text(
                "ភ្លេចពាក្យសម្ងាត់?",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
              ),
              const SizedBox(height: 10),
              Text(
                "កុំបារម្ភ! សូមបញ្ចូលអ៊ីមែលដែលបានចុះឈ្មោះ ដើម្បីទទួលយកលេខកូដ OTP។",
                style: TextStyle(color: textColor.withOpacity(0.6), height: 1.5),
              ),
              const SizedBox(height: 40),

              // រូបភាព Icon ធំ (ដាក់ក្នុងរង្វង់ដូច Login)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cardColor,
                      border: Border.all(color: accentColor, width: 2),
                      boxShadow: [
                        BoxShadow(color: accentColor.withOpacity(0.3), blurRadius: 20, spreadRadius: 1)
                      ]
                  ),
                  child: Icon(Icons.lock_reset_rounded, size: 80, color: textColor),
                ),
              ),
              const SizedBox(height: 40),

              // ប្រអប់បញ្ចូល Email (ប្រើ Style ថ្មី)
              _buildTextField(
                controller: _emailController,
                label: "អ៊ីមែលរបស់អ្នក",
                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 30),

              // ប៊ូតុងបញ្ជូន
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
                  onPressed: _handleSendEmail,
                  child: const Text("ទទួលយកកូដ OTP", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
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
  }) {
    return TextFormField(
      controller: controller,
      style: TextStyle(color: textColor), // ពណ៌អក្សរពេលវាយ
      keyboardType: TextInputType.emailAddress,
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
        if (value == null || value.isEmpty) {
          return 'សូមបំពេញអ៊ីមែល';
        }
        if (!value.contains('@')) {
          return 'ទម្រង់អ៊ីមែលមិនត្រឹមត្រូវ';
        }
        return null;
      },
    );
  }
}