import 'package:flutter/material.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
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
              Text("បង្កើតគណនី", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blue.shade900)),
              const Text("សូមបំពេញព័ត៌មានដើម្បីចុះឈ្មោះ", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),

              // ឈ្មោះ
              TextFormField(
                decoration: InputDecoration(labelText: "ឈ្មោះពេញ", prefixIcon: const Icon(Icons.person), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.isEmpty ? 'សូមបំពេញឈ្មោះ' : null,
              ),
              const SizedBox(height: 20),

              // អ៊ីមែល
              TextFormField(
                decoration: InputDecoration(labelText: "អ៊ីមែល", prefixIcon: const Icon(Icons.email), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.isEmpty ? 'សូមបំពេញអ៊ីមែល' : null,
              ),
              const SizedBox(height: 20),

              // លេខសម្ងាត់
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(labelText: "ពាក្យសម្ងាត់", prefixIcon: const Icon(Icons.lock), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.length < 6 ? 'ពាក្យសម្ងាត់យ៉ាងតិច ៦ ខ្ទង់' : null,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade900, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: _handleRegister,
                  child: const Text("ចុះឈ្មោះ", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}