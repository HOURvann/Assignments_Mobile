import 'package:flutter/material.dart';
import 'login_screen.dart'; // ត្រូវការ Import ដើម្បីធ្វើមុខងារ Logout
import 'home_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ពណ៌ Theme (យកតាមរូបភាពដែលព្រះអង្គផ្ញើមក)
  final Color bgColor = const Color(0xFF0F1115); // ផ្ទៃខាងក្រោយខ្មៅ/ទឹកប៊ិចដិត
  final Color menuBgColor = const Color(0xFF162544); // ផ្ទៃខាងក្រោយផ្នែក Menu
  final Color buttonBorderColor = const Color(0xFF2E5C85); // ពណ៌ស៊ុមប៊ូតុង
  final Color textColor = Colors.white;

  // មុខងារ Logout
  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: menuBgColor, // ផ្ទៃ Dialog ពណ៌ងងឹត
        title: Text("បញ្ជាក់ការចាកចេញ", style: TextStyle(color: textColor)),
        content: Text("តើអ្នកពិតជាចង់ចាកចេញពីគណនីមែនទេ?", style: TextStyle(color: textColor.withOpacity(0.7))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("បោះបង់", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
              );
            },
            child: const Text("ចាកចេញ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // ធ្វើឱ្យថ្លា
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (route) => false,
            );
                // បើមាន Page មុនអាចដាក់ Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          // ១. ផ្នែកខាងលើ (Profile Image & Info)
          const SizedBox(height: 10),
          Center(
            child: Column(
              children: [
                // រូប Profile
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                  child: const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    // ដាក់រូបតុក្កតាដូចក្នុងរូប
                    backgroundImage: NetworkImage("https://cdn-icons-png.flaticon.com/512/4140/4140048.png"),
                  ),
                ),
                const SizedBox(height: 15),
                // ឈ្មោះ
                Text(
                  "វីរៈ វណ្ណដា", // Vorn Vannda
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor),
                ),
                const SizedBox(height: 5),
                // Email
                Text(
                  "vaojfd@gmail.com",
                  style: TextStyle(fontSize: 14, color: textColor.withOpacity(0.6)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // ២. ផ្នែក Menu (Container ខាងក្រោម)
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
              decoration: BoxDecoration(
                color: menuBgColor, // ពណ៌ផ្ទៃ Menu
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, -5))
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("ការកំណត់ (Setting)", style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),

                    // បញ្ជី Menu ដូចរូបភាព
                    _buildMenuButton(Icons.person_outline, "Edit Profile", () {}),
                    const SizedBox(height: 15),

                    _buildMenuButton(Icons.favorite_border, "Favorite", () {}),
                    const SizedBox(height: 15),

                    _buildMenuButton(Icons.notifications_outlined, "Notifications", () {}),
                    const SizedBox(height: 15),

                    _buildMenuButton(Icons.lock_outline, "Password", () {}),
                    const SizedBox(height: 15),

                    _buildMenuButton(Icons.verified_user_outlined, "Privacy Policy", () {}),
                    const SizedBox(height: 15),

                    // ថែមថ្មី៖ ជំនួយ និងមតិយោបល់
                    _buildMenuButton(Icons.help_outline, "Help & Feedback", () {}),
                    const SizedBox(height: 15),

                    // ប៊ូតុង Log Out
                    _buildMenuButton(Icons.logout, "Log Out", _handleLogout, isLogout: true),

                    const SizedBox(height: 120), // ទុកឃ្លាខាងក្រោមបន្តិច
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget សម្រាប់បង្កើតប៊ូតុង Menu នីមួយៗ (Pill Shape Outline)
  Widget _buildMenuButton(IconData icon, String title, VoidCallback onTap, {bool isLogout = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          decoration: BoxDecoration(
            // ធ្វើស៊ុមជុំវិញ
            border: Border.all(color: buttonBorderColor, width: 1.5),
            borderRadius: BorderRadius.circular(30), // មូលកោង
            color: Colors.white.withOpacity(0.02), // ផ្ទៃខាងក្នុងថ្លាៗ
          ),
          child: Row(
            children: [
              Icon(icon, color: textColor, size: 24),
              const SizedBox(width: 20),
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}