import 'package:flutter/material.dart';
import 'quiz_screen.dart'; // ត្រូវប្រាកដថាមាន file នេះ
import '../signs_screen/signs_screen.dart'; // ត្រូវប្រាកដថាមាន file នេះ
import 'profile_screen.dart';
import 'lessons_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),        // 0
    const LessonsScreen(),      // 1: ដាក់ LessonsScreen ចូលត្រង់នេះ
    const SignsScreen(),        // 2
    const ProfileScreen(),      // 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _selectedIndex == 0 ? _buildHomeAppBar() : null,
      drawer: _buildDrawer(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blue.shade900,
          unselectedItemColor: Colors.grey.shade400,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: "ទំព័រដើម"),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: "មេរៀន"),
            BottomNavigationBarItem(icon: Icon(Icons.traffic_rounded), label: "ផ្លាកសញ្ញា"),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "គណនី"),
          ],
        ),
      ),
    );
  }

  AppBar _buildHomeAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.black87),
      title: Row(
        children: [
          CircleAvatar(backgroundColor: Colors.blue.shade50, child: Icon(Icons.person, color: Colors.blue.shade900)),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("សួស្តី, អ្នកបើកបរ", style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.bold)),
              Text("តោះរៀនច្បាប់ទាំងអស់គ្នា", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(icon: Icon(Icons.notifications_outlined, color: Colors.grey[700]), onPressed: () {})
      ],
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade900, Colors.blue.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.grey),
              ),
            ),
            accountName: const Text("គឹម ហាក់", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            accountEmail: const Text("kimhak@example.com", style: TextStyle(color: Colors.white70)),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(Icons.home_outlined, "ទំព័រដើម", () {
                  Navigator.pop(context);
                  setState(() => _selectedIndex = 0);
                }),
                _buildDrawerItem(Icons.info_outline, "អំពីកម្មវិធី", () {
                  Navigator.pop(context);
                  _showAboutDialog();
                }),
                _buildDrawerItem(Icons.contact_support_outlined, "ទាក់ទងយើង", () {Navigator.pop(context);}),
                _buildDrawerItem(Icons.share_outlined, "ចែករំលែកកម្មវិធី", () {Navigator.pop(context);}),
                const Divider(),
                _buildDrawerItem(Icons.settings_outlined, "ការកំណត់", () {Navigator.pop(context);}),
                _buildDrawerItem(Icons.logout, "ចាកចេញ", () {Navigator.pop(context);}),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("Version 1.0.0", style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade800),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      onTap: onTap,
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("អំពីកម្មវិធី"),
        content: const Text("កម្មវិធីរៀនច្បាប់ចរាចរណ៍ផ្លូវគោក\nជំនាន់ទី៖ ១.០.០"),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("បិទ"))],
      ),
    );
  }
}

// ============================================================================
// HomeContent (កន្លែងកែប្រែសំខាន់នៅទីនេះ)
// ============================================================================

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  // ❌ លុប _showStudentInfoDialog ចោល ព្រោះមិនត្រូវការទៀតទេ

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroCard(),
          const SizedBox(height: 25),

          const Text("ស្វែងរកឯកសារ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _buildSearchBar(),
          const SizedBox(height: 30),

          // Grid Menu
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.0,
            children: [
              _buildGridItem(Icons.auto_stories, "ទ្រឹស្តីបើកបរ", Colors.blue, () {}),

              // ✅ កែប្រែត្រង់នេះ៖ ចុចទៅចូល QuizScreen តែម្តង
              _buildGridItem(Icons.assignment_turned_in, "ប្រឡងសាកល្បង", Colors.orange, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // យើងបញ្ជូនឈ្មោះដែលបាន Login ទៅ (ឥឡូវដាក់ឈ្មោះ Hardcode សិន)
                    builder: (context) => const QuizScreen(userName: "គឹម ហាក់", userAge: 20),
                  ),
                );
              }),

              _buildGridItem(Icons.videogame_asset, "កម្សាន្ត", Colors.purple, () {}),

              _buildGridItem(Icons.traffic, "ផ្លាកសញ្ញា", Colors.green, () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SignsScreen()));
              }),
            ],
          ),

          const SizedBox(height: 30),
          _buildLocationCard(),
          const SizedBox(height: 30),
          _buildHistoryPreview(),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue.shade900, Colors.blue.shade600]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(8)),
                  child: const Text("សារដាស់តឿន", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 10),
                const Text("កុំភ្លេចពាក់មួកសុវត្ថិភាព!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 8),
                const Text("ការពារជីវិតខ្លួនឯង និងអ្នកដទៃ។", style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const Expanded(flex: 2, child: Icon(Icons.motorcycle, size: 80, color: Colors.white24)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "ស្វែងរកច្បាប់...",
          filled: true,
          fillColor: Colors.white,
          prefixIcon: Icon(Icons.search, color: Colors.blue.shade800),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String title, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      shadowColor: color.withOpacity(0.3),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, size: 40, color: color),
            ),
            const SizedBox(height: 15),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)]),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.location_on, size: 28, color: Colors.redAccent),
              const SizedBox(width: 15),
              const Expanded(child: Text("ស្វែងរកសាលាបង្រៀនបើកបរ?", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            ],
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade900),
              child: const Text("ស្វែងរកឥឡូវនេះ", style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildHistoryPreview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)]),
      child: Row(
        children: [
          const CircularProgressIndicator(value: 0.9, color: Colors.green),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("ពិន្ទុ: ៩/១០", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
              Text("ល្អណាស់! បន្តខិតខំទៀត", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }
}