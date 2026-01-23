import 'package:flutter/material.dart';
import 'new_password_screen.dart'; // ត្រូវប្រាកដថាមាន file នេះ

class OtpScreen extends StatefulWidget {
  final String email;
  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpController = TextEditingController();

  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme)
  final Color bgColor = const Color(0xFF161E31);      // ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42);    // ផ្ទៃប្រអប់
  final Color accentColor = const Color(0xFF3B6AA0);  // ពណ៌ស៊ុម/Highlight
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  void _verifyOtp() {
    // ឧទាហរណ៍៖ កំណត់ថា OTP ត្រូវតែមាន ៦ ខ្ទង់
    if (_otpController.text.length == 6) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const NewPasswordScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("សូមបញ្ចូលកូដ ៦ ខ្ទង់"),
          backgroundColor: Colors.redAccent,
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
        iconTheme: IconThemeData(color: textColor), // ព្រួញត្រឡប់ក្រោយពណ៌ស
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Icon សុវត្ថិភាព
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
              child: Icon(Icons.security, size: 60, color: textColor),
            ),

            const SizedBox(height: 30),

            Text(
                "ផ្ទៀងផ្ទាត់ OTP",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: textColor)
            ),

            const SizedBox(height: 10),

            Text(
                "កូដត្រូវបានផ្ញើទៅកាន់ ${widget.email}",
                textAlign: TextAlign.center,
                style: TextStyle(color: textColor.withOpacity(0.6))
            ),

            const SizedBox(height: 40),

            // ប្រអប់បញ្ចូល OTP (ឌីហ្សាញថ្មី)
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              // ពណ៌អក្សរពេលវាយ និងគម្លាតអក្សរ
              style: TextStyle(fontSize: 28, letterSpacing: 10, fontWeight: FontWeight.bold, color: accentColor),
              decoration: InputDecoration(
                counterText: "",
                hintText: "------",
                hintStyle: TextStyle(color: textColor.withOpacity(0.2), letterSpacing: 10),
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
                  borderSide: BorderSide(color: accentColor, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // ប៊ូតុងផ្ទៀងផ្ទាត់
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
                onPressed: _verifyOtp,
                child: const Text("ផ្ទៀងផ្ទាត់", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}