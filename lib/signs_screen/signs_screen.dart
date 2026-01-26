import 'dart:ui'; // ✅ សំខាន់ណាស់! ត្រូវតែមានទើបធ្វើកញ្ចក់បាន
import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

// ១. Model (រក្សាទុកដដែល)
class TrafficSign {
  final String title;
  final String category;
  final String categoryKh;
  final IconData icon;
  final Color color;

  TrafficSign({
    required this.title,
    required this.category,
    required this.categoryKh,
    required this.icon,
    required this.color,
  });
}

class SignsScreen extends StatefulWidget {
  const SignsScreen({super.key});

  @override
  State<SignsScreen> createState() => _SignsScreenState();
}

class _SignsScreenState extends State<SignsScreen> {
  // ពណ៌ដែលប្រើប្រាស់ (Deep Dark UI - ងងឹតជាងមុន កុំឱ្យចាំង)
  final Color bgColor = const Color(0xFF0F1115);      // ខ្មៅដិត (Deep Black/Blue)
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  // Data
  final List<TrafficSign> _allSigns = [
    TrafficSign(title: "ឈប់ (Stop)", category: "Prohibition", categoryKh: "ហាមឃាត់", icon: Icons.hexagon_outlined, color: Colors.redAccent),
    TrafficSign(title: "ហាមចត", category: "Prohibition", categoryKh: "ហាមឃាត់", icon: Icons.do_not_disturb_on, color: Colors.redAccent),
    TrafficSign(title: "ផ្លូវកោង", category: "Warning", categoryKh: "គ្រោះថ្នាក់", icon: Icons.turn_right, color: Colors.orangeAccent),
    TrafficSign(title: "ផ្លូវរអិល", category: "Warning", categoryKh: "គ្រោះថ្នាក់", icon: Icons.waves, color: Colors.orangeAccent),
    TrafficSign(title: "បត់ស្តាំ", category: "Mandatory", categoryKh: "បញ្ជា", icon: Icons.turn_right_rounded, color: Colors.blueAccent),
    TrafficSign(title: "ទៅមុខត្រង់", category: "Mandatory", categoryKh: "បញ្ជា", icon: Icons.arrow_upward, color: Colors.blueAccent),
    TrafficSign(title: "ហាមចូល", category: "Prohibition", categoryKh: "ហាមឃាត់", icon: Icons.remove_circle, color: Colors.redAccent),
    TrafficSign(title: "សាលារៀន", category: "Warning", categoryKh: "គ្រោះថ្នាក់", icon: Icons.school, color: Colors.orangeAccent),
  ];

  String _searchQuery = "";
  String _selectedCategory = "All";


  @override
  Widget build(BuildContext context) {
    // Logic Filter
    final filteredSigns = _allSigns.where((sign) {
      final matchesSearch = sign.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == "All" || sign.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // ១. Background Elements (Glow Effects)
          Positioned(top: -50, left: -50, child: _buildGlowOrb(Colors.blue, 200)),
          Positioned(bottom: 100, right: -50, child: _buildGlowOrb(Colors.purple, 250)),
          Positioned(top: 200, right: 20, child: _buildGlowOrb(Colors.orange.withOpacity(0.3), 150)),

          // ២. Content
          SafeArea(
            child: Column(
              children: [

                // --- Header (AppBar) ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: textColor),
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                                (route) => false,
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                      // បន្ថែមចំណងជើងនៅទីនេះ
                      Text(
                        "ផ្លាកសញ្ញាចរាចរណ៍",
                        style: TextStyle(
                          color: textColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ), // <--- កន្លែងដែលព្រះអង្គភ្លេចបិទពីមុន

                // --- Search Bar (Glass Style) ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _buildGlassContainer(
                    child: TextField(
                      style: TextStyle(color: textColor),
                      onChanged: (value) => setState(() => _searchQuery = value),
                      decoration: InputDecoration(
                        hintText: "ស្វែងរកផ្លាកសញ្ញា...",
                        hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
                        prefixIcon: Icon(Icons.search, color: textColor.withOpacity(0.7)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // --- Filter Chips ---
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _buildFilterChip("All", "ទាំងអស់", Colors.white),
                      const SizedBox(width: 10),
                      _buildFilterChip("Warning", "គ្រោះថ្នាក់", Colors.orangeAccent),
                      const SizedBox(width: 10),
                      _buildFilterChip("Prohibition", "ហាមឃាត់", Colors.redAccent),
                      const SizedBox(width: 10),
                      _buildFilterChip("Mandatory", "បញ្ជា", Colors.blueAccent),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // --- Grid View (Glass Cards) ---
                Expanded(
                  child: filteredSigns.isEmpty
                      ? Center(child: Text("រកមិនឃើញទិន្នន័យ", style: TextStyle(color: textColor.withOpacity(0.5))))
                      : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.85,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                    ),
                    itemCount: filteredSigns.length,
                    itemBuilder: (context, index) {
                      return _buildGlassSignCard(filteredSigns[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget: ដុំពន្លឺ Background (ដើម្បីឱ្យកញ្ចក់មើលទៅថ្លា)
  Widget _buildGlowOrb(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.15), // ពន្លឺព្រិលៗ
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.2), blurRadius: 100, spreadRadius: 20),
        ],
      ),
    );
  }

  // Widget: ប្រអប់កញ្ចក់ទូទៅ (សម្រាប់ Search)
  Widget _buildGlassContainer({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // ធ្វើឱ្យព្រិលខាងក្រោយ
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05), // ពណ៌សថ្លាៗ
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.1)), // ស៊ុមសថ្លា
          ),
          child: child,
        ),
      ),
    );
  }

  // Widget: Filter Chip (Glass Style)
  Widget _buildFilterChip(String categoryValue, String label, Color dotColor) {
    final isSelected = _selectedCategory == categoryValue;

    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = categoryValue),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              // បើ Select ដាក់ពណ៌ច្បាស់ បើអត់ដាក់ថ្លា
              color: isSelected ? dotColor.withOpacity(0.3) : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: isSelected ? dotColor.withOpacity(0.5) : Colors.white.withOpacity(0.1),
              ),
            ),
            child: Row(
              children: [
                if (categoryValue != "All") ...[
                  CircleAvatar(radius: 4, backgroundColor: dotColor),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : textColor.withOpacity(0.7),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget: Sign Card (REAL GLASSMORPHISM)
  Widget _buildGlassSignCard(TrafficSign sign) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        // ចំណុចសំខាន់៖ ធ្វើឱ្យ Background ខាងក្រោយកាតនេះព្រិល
        filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
        child: Container(
          decoration: BoxDecoration(
            // ដាក់ពណ៌សថ្លាៗ (5%)
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            // ស៊ុមពណ៌សស្តើងៗ ធ្វើឱ្យដូចគែមកញ្ចក់
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
            // ដាក់ Gradient តិចៗឱ្យដូចចំណាំងពន្លឺ
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.1),
                Colors.white.withOpacity(0.05),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon ក្នុងរង្វង់ (ថ្លាដូចគ្នា)
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: sign.color.withOpacity(0.2), // ពណ៌តាមប្រភេទសញ្ញា តែថ្លា
                    shape: BoxShape.circle,
                    boxShadow: [
                      // ពន្លឺ Glow តិចៗចេញពី Icon
                      BoxShadow(color: sign.color.withOpacity(0.3), blurRadius: 20, spreadRadius: 1)
                    ]
                ),
                child: Icon(sign.icon, size: 40, color: Colors.white), // Icon ពណ៌សឱ្យច្បាស់
              ),
              const SizedBox(height: 15),

              // ចំណងជើង
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  sign.title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(height: 10),

              // Tag ប្រាប់ប្រភេទ
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: sign.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: sign.color.withOpacity(0.5)),
                ),
                child: Text(
                  sign.categoryKh,
                  style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}