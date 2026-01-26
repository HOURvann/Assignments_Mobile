import 'package:flutter/material.dart';
import 'quiz_screen.dart'; // ត្រូវប្រាកដថាមាន file នេះ
import '../signs_screen/signs_screen.dart'; // ត្រូវប្រាកដថាមាន file នេះ
import 'profile_screen.dart';
import 'lessons_screen.dart';
import 'dart:ui'; // ត្រូវមានអាមួយនេះ ទើបប្រើកញ្ចក់ព្រិលបាន
import 'documents_screen.dart';
import 'quiz_category_screen.dart'; // ត្រូវមានបន្ទាត់នេះ
import 'theory_screen.dart';
import 'game_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme)
  final Color bgColor = const Color(0xFF161E31); // ពណ៌ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42); // ពណ៌កាត
  final Color accentColor = const Color(0xFF3B6AA0); // ពណ៌ស៊ុម
  final Color textColor = const Color(0xFFE0E0E0); // ពណ៌អក្សរ

  final List<Widget> _pages = [
    const HomeContent(),
    const LessonsScreen(),
    const SignsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          // ផ្នែកបង្ហាញ Page នីមួយៗ
          IndexedStack(
            index: _selectedIndex,
            children: _pages,
          ),

          // ផ្នែក Bottom Navigation Bar (ដាក់អណ្តែតខាងក្រោម)
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: _buildFloatingNavBar(),
          ),
        ],
      ),
    );
  }

  // បង្កើត Bottom Bar ថ្លា និងមាន Animation រត់
  Widget _buildFloatingNavBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(35),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFF2C3549).withOpacity(0.4),
            borderRadius: BorderRadius.circular(35),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: Stack(
            children: [
              // ១. ផ្នែក Background ពងក្រពើ (អ្នករត់)
              AnimatedAlign(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutQuad,
                alignment: Alignment(-1.0 + (_selectedIndex / 3) * 2.0, 0),
                child: FractionallySizedBox(
                  widthFactor: 0.25,
                  heightFactor: 0.75, // ១. ដំឡើងកម្ពស់បន្តិច (ពី 0.65 ទៅ 0.75)
                  child: Center(
                    child: Container(
                      width: 70, // ២. កែត្រង់នេះ៖ ដាក់ 70 (មុន 50) ដើម្បីឱ្យវាចេញរាងពងក្រពើវែង
                      height: 45,
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.3),
                        // ៣. ដាក់ BorderRadius ខ្ពស់ ដើម្បីឱ្យក្បាលទាំងសងខាងមូលស្អាត
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: accentColor.withOpacity(0.2), blurRadius: 8, spreadRadius: 1)
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ២. ផ្នែក Icon ខាងមុខ (នៅដដែល)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(Icons.home_outlined, 0),
                  _buildNavItem(Icons.menu_book_outlined, 1),
                  _buildNavItem(Icons.traffic_outlined, 2),
                  _buildNavItem(Icons.person_outline, 3),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  // function នេះកែឱ្យសាមញ្ញវិញ
  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _selectedIndex == index;

    return Expanded( // ប្រើ Expanded ដើម្បីឱ្យប៊ូតុងនីមួយៗមានទំហំស្មើគ្នា ១០០%
      child: GestureDetector(
        behavior: HitTestBehavior.translucent, // ចុចត្រង់ណាក៏ជាប់ដែរ
        onTap: () => setState(() => _selectedIndex = index),
        child: SizedBox(
          height: 70,
          child: Center(
            child: AnimatedScale(
              scale: isSelected ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 250),
              child: Icon(
                icon,
                size: 26,
                color: isSelected ? Colors.white : Colors.grey.withOpacity(0.6),
              ),
            ),
          ),
        ),
      ),
    );
  }

// --- Widget: Drawer (ម៉ឺនុយចំហៀងថ្មី) ---
  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        color: bgColor, // ពណ៌ផ្ទៃដូច Homepage
        child: Column(
          children: [
            // Header
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue.shade900, accentColor],
                ),
              ),
              currentAccountPicture: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const CircleAvatar(
                  backgroundImage: NetworkImage("https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
                ),
              ),
              accountName: const Text(
                "វ៉ន វណ្ណដា",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text(
                "kimhak@example.com",
                style: TextStyle(color: Colors.white70),
              ),
            ),

            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(Icons.home_outlined, "ទំព័រដើម", textColor, () {
                    Navigator.pop(context);
                  }),
                  _buildDrawerItem(Icons.info_outline, "អំពីកម្មវិធី", textColor, () {}),
                  _buildDrawerItem(Icons.help_outline, "ទាក់ទងយើង", textColor, () {}),
                  _buildDrawerItem(Icons.share_outlined, "ចែករំលែកកម្មវិធី", textColor, () {}),

                  Divider(color: textColor.withOpacity(0.2), indent: 20, endIndent: 20),

                  _buildDrawerItem(Icons.settings_outlined, "ការកំណត់", textColor, () {}),
                  _buildDrawerItem(Icons.logout, "ចាកចេញ", Colors.redAccent, () {}),
                ],
              ),
            ),

            // Version
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                "Version 1.0.0",
                style: TextStyle(color: textColor.withOpacity(0.3)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, Color color, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color, fontSize: 16)),
      trailing: Icon(Icons.arrow_forward_ios, size: 14, color: color.withOpacity(0.3)),
      onTap: onTap,
    );
  }
}

// ============================================================================
// HomeContent ថ្មី (FIXED: លុប Empty Card និងបន្ថែម 2 កាតថ្មី)
// ============================================================================
class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  // ១. បង្កើត Controller ដើម្បីចាប់សកម្មភាពអូស
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false; // សម្រាប់ដឹងថាគេបានអូសឬនៅ

  @override
  void initState() {
    super.initState();
    // ២. ដាក់អ្នកចាំស្តាប់ (Listener) ពេលគេអូស
    _scrollController.addListener(() {
      if (_scrollController.offset > 10 && !_isScrolled) {
        setState(() {
          _isScrolled = true; // បើអូសលើស 10px ឱ្យចេញ Shadow
        });
      } else if (_scrollController.offset <= 10 && _isScrolled) {
        setState(() {
          _isScrolled = false; // បើអូសមកលើវិញ ឱ្យបាត់ Shadow
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ពណ៌សម្រាប់ប្រើ
    final Color accentColor = const Color(0xFF3B6AA0);
    final Color cardColor = const Color(0xFF222C42);
    final Color textColor = const Color(0xFFE0E0E0);
    final Color bgColor = const Color(0xFF0F1115); // ពណ៌ Background របស់ App

    return SafeArea(
      child: Column(
        children: [

          // === ១. ផ្នែក Header (Animated Container) ===
          // ប្រើ AnimatedContainer ដើម្បីឱ្យការចេញ Shadow មើលទៅរលូន
          AnimatedContainer(
            duration: const Duration(milliseconds: 200), // រយៈពេលធ្វើចលនា
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
            decoration: BoxDecoration(
              color: _isScrolled ? bgColor : Colors.transparent, // ពេលអូសដាក់ពណ៌បាំងកុំឱ្យឃើញអក្សរពីក្រោយ
              border: _isScrolled
                  ? Border(bottom: BorderSide(color: Colors.white.withOpacity(0.1), width: 1))
                  : null, // បើអូស ចេញ Border ខាងក្រោម
              boxShadow: _isScrolled
                  ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ]
                  : [], // បើអូស ចេញ Shadow
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.menu, color: textColor, size: 28),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 15),
                Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: accentColor, width: 2),
                      ),
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage("https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                        child: const SizedBox(width: 6, height: 6),
                      ),
                    )
                  ],
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("សួស្ដី, អ្នកបើកបរ", style: TextStyle(color: textColor.withOpacity(0.6), fontSize: 10)),
                    Text("វ៉ន វណ្ណដា", style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.notifications_none, color: Colors.white),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          // === ២. ផ្នែក Content (Scrollable) ===
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController, // ៣. ដាក់ Controller ចូលទៅក្នុងនេះ
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // --- Hero Card ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade900, accentColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: accentColor.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))
                      ],
                    ),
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
                                child: const Text("ពិសេស!", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                "ក្លាយជាអ្នកបើកបរ\nដ៏ជំនាញនៅទីនេះ!",
                                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, height: 1.2),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "រៀនទ្រឹស្តី និងប្រឡងសាកល្បងដោយឥតគិតថ្លៃ។",
                                style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 10),
                              ),
                              const SizedBox(height: 15),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.blue.shade900,
                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
                                  minimumSize: const Size(0, 32),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                                child: const Text("ចាប់ផ្តើមរៀន", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Center(
                            child: Image.network(
                              "https://cdn-icons-png.flaticon.com/512/3202/3202926.png",
                              height: 100,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.local_taxi, size: 80, color: Colors.white24);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // --- Search Bar ---
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F1623),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: accentColor.withOpacity(0.5)),
                    ),
                    child: TextField(
                      style: TextStyle(color: textColor),
                      decoration: InputDecoration(
                        hintText: "ស្វែងរកមេរៀន, ផ្លាកសញ្ញា...",
                        hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
                        prefixIcon: Icon(Icons.search, color: textColor.withOpacity(0.7)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // --- List Items ---

                  _buildActionCard(context, "មេរៀនទ្រឹស្តី", Icons.menu_book_outlined, Colors.blue, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const TheoryScreen()));
                  }),
                  const SizedBox(height: 15),

                  _buildActionCard(context, "ប្រឡងសាកល្បង", Icons.assignment_turned_in, Colors.orange, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizCategoryScreen()));
                  }),
                  const SizedBox(height: 15),

                  _buildActionCard(
                      context,
                      "កម្សាន្ត",
                      Icons.videogame_asset,
                      Colors.purple,
                          () {
                        // ដាក់ Navigator ទៅ GameScreen
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const GameScreen())
                        );
                      }
                  ),
                  const SizedBox(height: 15),
                  _buildActionCard(context, "ផ្លាកសញ្ញា", Icons.traffic, Colors.green, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const SignsScreen()));
                  }),
                  const SizedBox(height: 15),

                  _buildActionCard(context, "ឯកសារច្បាប់", Icons.gavel_rounded, Colors.pinkAccent, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const DocumentsScreen()));
                  }),
                  const SizedBox(height: 15),

                  _buildActionCard(context, "ប្រវត្តិពិន្ទុ", Icons.history_edu, Colors.tealAccent, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget បង្កើតកាតមុខងារ
  Widget _buildActionCard(BuildContext context, String title, IconData icon, Color iconColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        width: double.infinity,
        decoration: BoxDecoration(
            color: const Color(0xFF222C42),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFF3B6AA0), width: 1.5),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 2))
            ]
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFFE0E0E0),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios, color: Colors.white.withOpacity(0.3), size: 16),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}