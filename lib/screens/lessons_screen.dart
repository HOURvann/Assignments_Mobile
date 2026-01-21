import 'package:flutter/material.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  // ទិន្នន័យមេរៀន (អាចទាញពី Database ថ្ងៃក្រោយ)
  final List<Map<String, dynamic>> _lessons = [
    {
      "title": "ជំពូកទី ១",
      "subtitle": "បទប្បញ្ញត្តិទូទៅ",
      "description": "ការយល់ដឹងអំពីនិយមន័យ និងវិសាលភាពនៃច្បាប់។",
      "icon": Icons.menu_book,
      "color": Colors.blue,
      "progress": 0.8, // រៀនបាន 80%
    },
    {
      "title": "ជំពូកទី ២",
      "subtitle": "អ្នកបើកបរ",
      "description": "លក្ខខណ្ឌ និងកាតព្វកិច្ចរបស់អ្នកបើកបរយានយន្ត។",
      "icon": Icons.person_pin_circle,
      "color": Colors.orange,
      "progress": 0.3, // រៀនបាន 30%
    },
    {
      "title": "ជំពូកទី ៣",
      "subtitle": "យានយន្ត",
      "description": "លក្ខណៈបច្ចេកទេស និងការត្រួតពិនិត្យយានយន្ត។",
      "icon": Icons.directions_car,
      "color": Colors.purple,
      "progress": 0.0, // មិនទាន់រៀន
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
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("មេរៀនច្បាប់", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.grey),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ១. បដា "រៀនបន្ត" (Continue Learning)
            const Text("រៀនបន្ត", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildContinueLearningCard(),

            const SizedBox(height: 30),

            // ២. បញ្ជីមេរៀនទាំងអស់
            const Text("មេរៀនទាំងអស់", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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

  // Widget: កាត "រៀនបន្ត" (ធំនៅខាងលើ)
  Widget _buildContinueLearningCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade800, Colors.blue.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
                  child: const Text("កំពុងរៀន", style: TextStyle(color: Colors.white, fontSize: 10)),
                ),
                const SizedBox(height: 10),
                const Text("ជំពូកទី ១: បទប្បញ្ញត្តិទូទៅ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 5),
                const Text("នៅសល់ ២ ផ្នែកទៀតចប់ហើយ", style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 15),
                // Progress Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: 0.8,
                    backgroundColor: Colors.blue.shade900,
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
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            // ដាក់កូដដើម្បីចូលទៅអានមេរៀននៅទីនេះ
            // Navigator.push(...);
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
                    color: lesson['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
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
                      Text(lesson['subtitle'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                      const SizedBox(height: 4),
                      Text(lesson['description'], style: TextStyle(fontSize: 12, color: Colors.grey[500]), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),

                // ព្រួញ ឬ Progress
                lesson['progress'] > 0
                    ? CircularProgressIndicator(value: lesson['progress'], backgroundColor: Colors.grey[100], color: lesson['color'], strokeWidth: 3)
                    : const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}