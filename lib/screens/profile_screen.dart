import 'package:flutter/material.dart';
import 'login_screen.dart'; // ត្រូវការ Import ដើម្បីធ្វើមុខងារ Logout

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  // មុខងារ Logout
  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("បញ្ជាក់ការចាកចេញ"),
        content: const Text("តើអ្នកពិតជាចង់ចាកចេញពីគណនីមែនទេ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // បិទ Dialog
            child: const Text("បោះបង់", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              // បិទ Dialog ហើយត្រឡប់ទៅ Login Screen វិញ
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
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("គណនីរបស់ខ្ញុំ", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ១. ផ្នែក Header (រូប និងឈ្មោះ)
            _buildProfileHeader(),
            const SizedBox(height: 25),

            // ២. ផ្នែកស្ថិតិ (Statistics)
            _buildStatDashboard(),
            const SizedBox(height: 25),

            // ៣. ផ្នែក Menu ផ្សេងៗ
            _buildMenuSection(),

            const SizedBox(height: 30),

            // ៤. ប៊ូតុង Logout
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _handleLogout,
                child: const Text("ចាកចេញពីគណនី", style: TextStyle(color: Colors.red, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget: Header
  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue.shade100, width: 4),
              ),
              child: const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 60, color: Colors.grey),
                // ដាក់រូបពិត៖ backgroundImage: NetworkImage("URL"),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.blue.shade900, shape: BoxShape.circle),
                child: const Icon(Icons.edit, color: Colors.white, size: 18),
              ),
            )
          ],
        ),
        const SizedBox(height: 15),
        const Text("សួស្តី, គឹម ហាក់", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text("kimhak@example.com", style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  // Widget: Statistics Dashboard
  Widget _buildStatDashboard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStatItem("ចំនួនប្រឡង", "12", Colors.blue),
          Container(height: 40, width: 1, color: Colors.grey[200]),
          _buildStatItem("មធ្យមភាគ", "8.5", Colors.orange),
          Container(height: 40, width: 1, color: Colors.grey[200]),
          _buildStatItem("និទ្ទេស", "ល្អ", Colors.green),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  // Widget: Menu Section
  Widget _buildMenuSection() {
    return Column(
      children: [
        _buildMenuItem(Icons.person_outline, "កែប្រែព័ត៌មានផ្ទាល់ខ្លួន", () {}),
        _buildMenuItem(Icons.lock_outline, "ផ្លាស់ប្តូរពាក្យសម្ងាត់", () {}),
        _buildMenuItem(Icons.bookmark_border, "មេរៀនដែលបានរក្សាទុក", () {}),
        _buildMenuItem(Icons.history, "ប្រវត្តិការប្រឡង", () {}),
        _buildMenuItem(Icons.help_outline, "ជំនួយ និងមតិយោបល់", () {}),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: Colors.blue.shade900, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}