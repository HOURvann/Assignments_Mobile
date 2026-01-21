import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'register_screen.dart'; // យើងនឹងបង្កើត file នេះនៅជំហានទី ២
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

  // មុខងារ Login (ឧទាហរណ៍)
  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      // កន្លែងនេះថ្ងៃក្រោយយើងនឹងដាក់ Logic ឆែកជាមួយ Firebase
      // ឥឡូវដាក់ឱ្យចូលបានគ្រប់គ្នាសិន
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                Icon(Icons.lock_person_rounded, size: 100, color: Colors.blue.shade900),
                const SizedBox(height: 20),
                Text(
                  "សូមស្វាគមន៍មកកាន់\nកម្មវិធីរៀនច្បាប់ចរាចរណ៍",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
                ),
                const SizedBox(height: 10),
                const Text("ចូលប្រើប្រាស់ដើម្បីចាប់ផ្តើម", style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 40),

                // ប្រអប់ Email
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "អ៊ីមែល",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'សូមបំពេញអ៊ីមែល';
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // ប្រអប់ Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "ពាក្យសម្ងាត់",
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'សូមបំពេញពាក្យសម្ងាត់';
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // ភ្លេចលេខសម្ងាត់
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // ថែម ៣ បន្ទាត់នេះចូល ដើម្បីឱ្យវាលោតទៅផ្ទាំងថ្មី
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                      );
                    },
                    child: const Text("ភ្លេចពាក្យសម្ងាត់?"),
                  ),
                ),
                const SizedBox(height: 20),

                // ប៊ូតុង Login
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade900,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _handleLogin,
                    child: const Text("ចូលប្រើប្រាស់", style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),

                const SizedBox(height: 30),

                // ប៊ូតុងទៅចុះឈ្មោះ
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("មិនទាន់មានគណនី? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                      },
                      child: Text(
                        "ចុះឈ្មោះ",
                        style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold),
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
}