import 'package:flutter/material.dart';

// ១. កែ Model៖ បន្ថែម variable color
class TrafficSign {
  final String title;
  final String category; // Warning, Prohibition, Mandatory
  final IconData icon;
  final Color color; // <--- បន្ថែមថ្មីត្រង់នេះ

  TrafficSign({
    required this.title,
    required this.category,
    required this.icon,
    required this.color, // <--- តម្រូវឱ្យដាក់ពណ៌
  });
}

class SignsScreen extends StatefulWidget {
  const SignsScreen({super.key});

  @override
  State<SignsScreen> createState() => _SignsScreenState();
}

class _SignsScreenState extends State<SignsScreen> {
  // ២. កែ Data៖ កំណត់ពណ៌ឱ្យត្រូវតាមប្រភេទសញ្ញា
  final List<TrafficSign> _allSigns = [
    TrafficSign(title: "ឈប់ (Stop)", category: "Prohibition", icon: Icons.hexagon_outlined, color: Colors.red),
    TrafficSign(title: "ហាមចត", category: "Prohibition", icon: Icons.do_not_disturb_on, color: Colors.red),
    TrafficSign(title: "ផ្លូវកោង", category: "Warning", icon: Icons.turn_right, color: Colors.orange),
    TrafficSign(title: "ផ្លូវរអិល", category: "Warning", icon: Icons.waves, color: Colors.orange),
    TrafficSign(title: "បត់ស្តាំ", category: "Mandatory", icon: Icons.turn_right_rounded, color: Colors.blue),
    TrafficSign(title: "ទៅមុខត្រង់", category: "Mandatory", icon: Icons.arrow_upward, color: Colors.blue),
    TrafficSign(title: "ហាមចូល", category: "Prohibition", icon: Icons.remove_circle, color: Colors.red),
    TrafficSign(title: "សាលារៀន", category: "Warning", icon: Icons.school, color: Colors.orange),
  ];

  String _searchQuery = "";
  String _selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    // Logic សម្រាប់ Filter និង Search (នៅដដែល)
    final filteredSigns = _allSigns.where((sign) {
      final matchesSearch = sign.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == "All" || sign.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("ផ្លាកសញ្ញាចរាចរណ៍", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      body: Column(
        children: [
          // ប្រអប់ Search
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: "ស្វែងរកផ្លាកសញ្ញា...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              ),
            ),
          ),

          // ប៊ូតុង Filter
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterChip("All", "ទាំងអស់"),
                const SizedBox(width: 10),
                _buildFilterChip("Warning", "សញ្ញាគ្រោះថ្នាក់"),
                const SizedBox(width: 10),
                _buildFilterChip("Prohibition", "សញ្ញាហាមឃាត់"),
                const SizedBox(width: 10),
                _buildFilterChip("Mandatory", "សញ្ញាបញ្ជា"),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Grid View
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: filteredSigns.length,
              itemBuilder: (context, index) {
                final sign = filteredSigns[index];
                return _buildSignCard(sign);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String categoryValue, String label) {
    final isSelected = _selectedCategory == categoryValue;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = categoryValue),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent[700] : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[700],
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ៣. កែ UI៖ យកពណ៌មកប្រើ (Modern Style)
  Widget _buildSignCard(TrafficSign sign) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        // ដាក់ Border ពណ៌ស្តើងៗតាមប្រភេទសញ្ញា
        border: Border.all(color: sign.color.withOpacity(0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: sign.color.withOpacity(0.1), // ស្រមោលមានពណ៌
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // រង្វង់ផ្ទៃខាងក្រោយ Icon (ពណ៌ស្តើង)
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: sign.color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            // Icon ពណ៌ដិត
            child: Icon(sign.icon, size: 45, color: sign.color),
          ),
          const SizedBox(height: 15),

          Text(
            sign.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          // Tag ប្រាប់ប្រភេទសញ្ញា
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: sign.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              sign.category,
              style: TextStyle(fontSize: 10, color: sign.color, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}