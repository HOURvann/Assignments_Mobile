import 'package:flutter/material.dart';
import 'otp_screen.dart'; // ត្រូវប្រាកដថាព្រះអង្គបានបង្កើត file នេះហើយ (តាមជំហានទី ២ ដែលខ្ញុំបានផ្ញើជូនមុននេះ)

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // មុខងារនេះនឹងដំណើរការពេលចុចប៊ូតុង
  void _handleSendEmail() {
    if (_formKey.currentState!.validate()) {
      // រុញទៅកាន់ OtpScreen ដោយផ្ញើ Email ទៅជាមួយ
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.blue.shade900),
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
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
              ),
              const SizedBox(height: 10),
              const Text(
                "កុំបារម្ភ! សូមបញ្ចូលអ៊ីមែលដែលបានចុះឈ្មោះ ដើម្បីទទួលយកលេខកូដ OTP។",
                style: TextStyle(color: Colors.grey, height: 1.5),
              ),
              const SizedBox(height: 40),

              // រូបភាព Icon ធំ
              Center(
                child: Icon(Icons.lock_reset_rounded, size: 100, color: Colors.blue.shade100),
              ),
              const SizedBox(height: 40),

              // ប្រអប់បញ្ចូល Email
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "អ៊ីមែលរបស់អ្នក",
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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
              ),
              const SizedBox(height: 30),

              // ប៊ូតុងបញ្ជូន
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade900,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _handleSendEmail,
                  child: const Text("ទទួលយកកូដ OTP", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}