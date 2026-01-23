import 'package:flutter/material.dart';
import 'quiz_screen.dart'; // ហៅទំព័រប្រឡងមកប្រើ

class QuizCategoryScreen extends StatelessWidget {
  const QuizCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ពណ៌ Background (Dark Blue Gradient ដូចរូប)
    final Color bgColorTop = const Color(0xFF161E31);
    final Color bgColorBottom = const Color(0xFF0F1115);

    // ទិន្នន័យប្រភេទប័ណ្ណ (Icon និងអក្សរខ្មែរ)
    final List<Map<String, dynamic>> categories = [
      {
        'id': 'A',
        'label': 'ក',
        'title': 'ទោចក្រយានយន្ត (Moto)',
        'icon': Icons.two_wheeler,
        'color': Colors.cyanAccent
      },
      {
        'id': 'B',
        'label': 'ខ',
        'title': 'រថយន្តទេសចរណ៍ (Car)',
        'icon': Icons.directions_car,
        'color': Colors.orangeAccent
      },
      {
        'id': 'C',
        'label': 'គ',
        'title': 'រថយន្តដឹកទំនិញ (Truck)',
        'icon': Icons.local_shipping,
        'color': Colors.greenAccent
      },
      {
        'id': 'D',
        'label': 'ឃ',
        'title': 'រថយន្តដឹកអ្នកដំណើរ (Bus)',
        'icon': Icons.directions_bus,
        'color': Colors.purpleAccent
      },
      {
        'id': 'E',
        'label': 'ង',
        'title': 'រថយន្តសណ្តោង (Heavy)',
        'icon': Icons.agriculture, // ឬប្រើ local_shipping ធំ
        'color': Colors.redAccent
      },
    ];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("ជ្រើសរើសប្រភេទប័ណ្ណ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [bgColorTop, bgColorBottom],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 100), // ទុកចន្លោះខាងលើ

            // រូប Icon ឬ Logo ក្រសួងតូចមួយនៅខាងលើ (Optional)
            const Icon(Icons.assignment_ind_outlined, size: 60, color: Colors.white54),
            const SizedBox(height: 20),

            const Text(
              "សូមជ្រើសរើសប្រភេទយានយន្ត\nដែលអ្នកចង់ប្រឡង",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 30),

            // បញ្ជីប្រភេទប័ណ្ណ (List)
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: categories.length,
                separatorBuilder: (ctx, index) => const SizedBox(height: 15),
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return _buildCategoryCard(context, cat);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, Map<String, dynamic> category) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF222C42), // ពណ៌កាត
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            // ពេលចុច នាំទៅកាន់ QuizScreen
            // (យើងអាចបញ្ជូនប្រភេទប័ណ្ណទៅតាមក្រោយបាន)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuizScreen(
                  userName: "User", // ដាក់ឈ្មោះបណ្តោះអាសន្ន ឬទាញពី Profile
                  userAge: 0,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: Row(
              children: [
                // ១. អក្សរខ្មែរ (ក, ខ, គ...)
                Container(
                  width: 50,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: category['color'].withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: category['color'], width: 2),
                  ),
                  child: Text(
                    category['label'],
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: category['color'],
                      fontFamily: 'KhmerOSMoul', // បើមាន Font
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                // ២. រូប Icon យានយន្ត
                Icon(category['icon'], color: Colors.white70, size: 35),

                const SizedBox(width: 20),

                // ៣. ឈ្មោះប្រភេទ
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category['title'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "ប្រភេទ ${category['label']}",
                        style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
                      ),
                    ],
                  ),
                ),

                // ៤. ព្រួញ
                const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}