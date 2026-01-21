import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  final String userName;
  final int userAge;

  // ទទួលឈ្មោះ និងអាយុពីទំព័រដើម
  const QuizScreen({super.key, required this.userName, required this.userAge});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // ទិន្នន័យសំណួរ (យើងដាក់ផ្ទាល់សិន ចាំពេលក្រោយចាំដកពី Database)
  List<Map<String, dynamic>> questions = [
    {
      'question': 'តើភ្លើងសញ្ញាចរាចរណ៍ ពណ៌ក្រហម មានន័យដូចម្តេច?',
      'answers': ['អនុញ្ញាតឱ្យទៅ', 'ត្រៀមឈប់', 'ហាមឃាត់មិនឱ្យទៅ', 'បន្ថយល្បឿន'],
      'correctIndex': 2, // ចម្លើយត្រូវគឺលេខ 2 (រាប់ពី 0, 1, 2...)
    },
    {
      'question': 'តើអ្នកបើកបរត្រូវមានអាយុយ៉ាងតិចប៉ុន្មាន ដើម្បីប្រឡងយកប័ណ្ណបើកបរម៉ូតូ?',
      'answers': ['១៥ ឆ្នាំ', '១៦ ឆ្នាំ', '១៨ ឆ្នាំ', '២០ ឆ្នាំ'],
      'correctIndex': 1,
    },
    {
      'question': 'ពេលស្រវឹង តើអ្នកគួរធ្វើដូចម្តេច?',
      'answers': ['បើកបរលឿនៗ', 'ឈប់សម្រាក ឬឱ្យគេជូនទៅ', 'ផឹកទឹកក្រូចហើយបើកបរ', 'បើកបរយឺតៗ'],
      'correctIndex': 1,
    },
  ];

  int currentQuestionIndex = 0; // កំណត់ថាកំពុងនៅសំណួរទីប៉ុន្មាន
  int score = 0; // ពិន្ទុ

  void _answerQuestion(int index) {
    // ពិនិត្យចម្លើយ៖ បើចម្លើយដែលចុច ដូចគ្នានឹងចម្លើយត្រូវ
    if (index == questions[currentQuestionIndex]['correctIndex']) {
      score++; // បូកពិន្ទុ ១
    }

    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++; // ទៅសំណួរបន្ទាប់
      } else {
        // អស់សំណួរហើយ -> បង្ហាញលទ្ធផល
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("លទ្ធផលការប្រឡង"),
        content: Text("សួស្តី ${widget.userName}!\nអ្នកទទួលបានពិន្ទុ: $score / ${questions.length}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // បិទ Dialog
              Navigator.pop(context); // ត្រឡប់ទៅ Home វិញ
            },
            child: const Text("បិទ"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('សំណួរទី ${currentQuestionIndex + 1}'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // បង្ហាញសំណួរ
            Text(
              questions[currentQuestionIndex]['question'],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // បង្ហាញប៊ូតុងចម្លើយ (ប្រើ Loop បង្កើតប៊ូតុង)
            ...(questions[currentQuestionIndex]['answers'] as List<String>).asMap().entries.map((entry) {
              int idx = entry.key;
              String val = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () => _answerQuestion(idx),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text(val, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}