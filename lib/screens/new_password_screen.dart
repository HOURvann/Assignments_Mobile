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

  void _handleSavePassword() {
    if (_formKey.currentState!.validate()) {
      // បិទផ្ទាំងទាំងអស់មុនៗ ហើយចូលទៅ Home Screen តែម្តង
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false, // លុប route ចាស់ៗចោល (Back ទៅវិញមិនកើត)
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("ប្តូរលេខសម្ងាត់ជោគជ័យ!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("បង្កើតពាក្យសម្ងាត់ថ្មី", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(Icons.security, size: 80, color: Colors.blue),
              const SizedBox(height: 30),

              // លេខសម្ងាត់ថ្មី
              TextFormField(
                controller: _newPassController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "ពាក្យសម្ងាត់ថ្មី",
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) {
                  if (value == null || value.length < 6) return 'យ៉ាងតិច ៦ ខ្ទង់';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // បញ្ជាក់លេខសម្ងាត់
              TextFormField(
                controller: _confirmPassController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "បញ្ជាក់ពាក្យសម្ងាត់",
                  prefixIcon: const Icon(Icons.lock_check),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) {
                  if (value != _newPassController.text) return 'ពាក្យសម្ងាត់មិនដូចគ្នាទេ';
                  return null;
                },
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700, // ប្រើពណ៌បៃតងបញ្ជាក់ជោគជ័យ
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _handleSavePassword,
                  child: const Text("រក្សាទុក & ចូលប្រើប្រាស់", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}