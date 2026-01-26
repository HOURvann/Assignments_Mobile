import 'package:flutter/material.dart';
import 'dart:ui';


class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  // ពណ៌ដែលប្រើប្រាស់ (Dark UI Theme - ដូច Home Screen)
  final Color bgColor = const Color(0xFF161E31);      // ផ្ទៃខាងក្រោយ
  final Color cardColor = const Color(0xFF222C42);    // ផ្ទៃប្រអប់
  final Color accentColor = const Color(0xFF3B6AA0);  // ពណ៌ស៊ុម/Highlight
  final Color textColor = const Color(0xFFE0E0E0);    // ពណ៌អក្សរ

  // ទិន្នន័យមេរៀន
  final List<Map<String, dynamic>> _lessons = [
    {
      "title": "ជំពូកទី ១",
      "subtitle": "បទប្បញ្ញត្តិទូទៅ",
      "description": "ការយល់ដឹងអំពីនិយមន័យ និងវិសាលភាពនៃច្បាប់។",
      "icon": Icons.menu_book,
      "color": Colors.blue,
      "progress": 0.8,
    },
    {
      "title": "ជំពូកទី ២",
      "subtitle": "អ្នកបើកបរ",
      "description": "លក្ខខណ្ឌ និងកាតព្វកិច្ចរបស់អ្នកបើកបរយានយន្ត។",
      "icon": Icons.person_pin_circle,
      "color": Colors.orange,
      "progress": 0.3,
    },
    {
      "title": "ជំពូកទី ៣",
      "subtitle": "យានយន្ត",
      "description": "លក្ខណៈបច្ចេកទេស និងការត្រួតពិនិត្យយានយន្ត។",
      "icon": Icons.directions_car,
      "color": Colors.purple,
      "progress": 0.0,
    },
    {
      "title": "ជំពូកទី ៤",
      "subtitle": "សញ្ញាចរាចរណ៍",
      "description": "ការប្រើប្រាស់ភ្លើងសញ្ញា និងផ្លាកសញ្ញាផ្សេងៗ។",
      "icon": Icons.traffic,
      "color": Colors.green,
      "progress": 0.0,
    },
    {
      "title": "ជំពូកទី ៥",
      "subtitle": "ការផាកពិន័យ",
      "description": "កម្រិតនៃការពិន័យចំពោះបទល្មើសនីមួយៗ។",
      "icon": Icons.warning_amber_rounded,
      "color": Colors.red,
      "progress": 0.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor, // ប្រើពណ៌ផ្ទៃងងឹត
      appBar: AppBar(
        title: Text("មេរៀនច្បាប់", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, // ធ្វើឱ្យថ្លា
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: textColor), // Icon ពណ៌ស
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: textColor.withOpacity(0.7)),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 100), // Bottom 100 ដើម្បីកុំឱ្យបាំង Nav Bar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ១. បដា "រៀនបន្ត"
            Text("រៀនបន្ត", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 15),
            _buildContinueLearningCard(),

            const SizedBox(height: 30),

            // ២. បញ្ជីមេរៀនទាំងអស់
            Text("មេរៀនទាំងអស់", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 15),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _lessons.length,
              itemBuilder: (context, index) {
                return _buildLessonCard(_lessons[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget: កាត "រៀនបន្ត"
  Widget _buildContinueLearningCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade900, accentColor], // Gradient ពណ៌ទឹកប៊ិច
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: accentColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
        ],
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(8)),
                  child: const Text("កំពុងរៀន", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 10),
                const Text("ជំពូកទី ១: បទប្បញ្ញត្តិទូទៅ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 5),
                Text("នៅសល់ ២ ផ្នែកទៀតចប់ហើយ", style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                const SizedBox(height: 15),
                // Progress Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: 0.8,
                    backgroundColor: Colors.black26, // ពណ៌ផ្ទៃក្រោយ Progress ងងឹត
                    color: Colors.orangeAccent,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
          )
        ],
      ),
    );
  }

  // Widget: កាតមេរៀននីមួយៗ
  Widget _buildLessonCard(Map<String, dynamic> lesson) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: cardColor, // ពណ៌ប្រអប់ងងឹត
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 2))
        ],
        border: Border.all(color: accentColor.withOpacity(0.3)), // ស៊ុមពណ៌ខៀវស្រាល
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            // ដាក់កូដដើម្បីចូលទៅអានមេរៀន
          },
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                // Icon ប្រអប់
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: lesson['color'].withOpacity(0.15), // ពណ៌ផ្ទៃក្រោយ Icon
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: lesson['color'].withOpacity(0.3)),
                  ),
                  child: Icon(lesson['icon'], color: lesson['color'], size: 30),
                ),
                const SizedBox(width: 15),

                // អក្សរ
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lesson['title'], style: TextStyle(color: lesson['color'], fontSize: 12, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(lesson['subtitle'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
                      const SizedBox(height: 4),
                      Text(lesson['description'], style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.5)), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),

                // ព្រួញ ឬ Progress
                lesson['progress'] > 0
                    ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                      value: lesson['progress'],
                      backgroundColor: Colors.grey.withOpacity(0.2),
                      color: lesson['color'],
                      strokeWidth: 3
                  ),
                )
                    : Icon(Icons.arrow_forward_ios, size: 16, color: textColor.withOpacity(0.3)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}