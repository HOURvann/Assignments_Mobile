import 'package:flutter/material.dart';
import 'home_screen.dart'; // Import ដើម្បីត្រឡប់ទៅ Home វិញពេលចប់

class QuizScreen extends StatefulWidget {
  final String userName;
  final int userAge;

  const QuizScreen({super.key, required this.userName, required this.userAge});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // ពណ៌ Theme
  final Color bgColor = const Color(0xFF0F1115);
  final Color cardColor = const Color(0xFF222C42);
  final Color accentColor = const Color(0xFF3B6AA0);
  final Color textColor = const Color(0xFFE0E0E0);

  // ទិន្នន័យសំណួរ (១០ សំណួរ)
  List<Map<String, dynamic>> questions = [
    {
      'question': 'តើភ្លើងសញ្ញាចរាចរណ៍ ពណ៌ក្រហម មានន័យដូចម្តេច?',
      'answers': ['អនុញ្ញាតឱ្យទៅ', 'ត្រៀមឈប់', 'ហាមឃាត់មិនឱ្យទៅ', 'បន្ថយល្បឿន'],
      'correctIndex': 2,
    },
    {
      'question': 'តើអ្នកបើកបរត្រូវមានអាយុយ៉ាងតិចប៉ុន្មាន ដើម្បីប្រឡងយកប័ណ្ណបើកបរម៉ូតូ (កម្លាំងលើស ១២៥cc)?',
      'answers': ['១៥ ឆ្នាំ', '១៦ ឆ្នាំ', '១៨ ឆ្នាំ', '២០ ឆ្នាំ'],
      'correctIndex': 2, // ច្បាប់ថ្មី ១៨ឆ្នាំ
    },
    {
      'question': 'ពេលស្រវឹង តើអ្នកគួរធ្វើដូចម្តេច?',
      'answers': ['បើកបរលឿនៗ', 'ឈប់សម្រាក ឬឱ្យគេជូនទៅ', 'ផឹកទឹកក្រូចហើយបើកបរ', 'បើកបរយឺតៗ'],
      'correctIndex': 1,
    },
    {
      'question': 'តើអ្នកបើកបរទោចក្រយានយន្ត ត្រូវពាក់មួកសុវត្ថិភាពនៅពេលណា?',
      'answers': ['ពេលយប់ប៉ុណ្ណោះ', 'ពេលប៉ូលិសចាប់', 'គ្រប់ពេលធ្វើដំណើរ', 'ពេលជិះផ្លូវឆ្ងាយ'],
      'correctIndex': 2,
    },
    {
      'question': 'តើផ្លាកសញ្ញាដែលមានរាងត្រីកោណ ផ្ទៃពណ៌លឿង ជាសញ្ញាអ្វី?',
      'answers': ['សញ្ញាហាមឃាត់', 'សញ្ញាបញ្ជា', 'សញ្ញាគ្រោះថ្នាក់', 'សញ្ញាផ្តល់ព័ត៌មាន'],
      'correctIndex': 2,
    },
    {
      'question': 'នៅពេលដល់ផ្លូវបំបែកដែលគ្មានភ្លើងសញ្ញា តើអ្នកត្រូវផ្តល់សិទ្ធិឱ្យយានខាងណាទៅមុន?',
      'answers': ['ខាងឆ្វេងដៃ', 'ខាងស្តាំដៃ', 'ខាងណាក៏បាន', 'អ្នកបើកលឿនជាង'],
      'correctIndex': 1, // ផ្តល់សិទ្ធិឱ្យស្តាំ
    },
    {
      'question': 'តើការប្រើប្រាស់ទូរស័ព្ទដៃនៅពេលបើកបរ ត្រូវបានអនុញ្ញាតដែរឬទេ?',
      'answers': ['បាន ប្រសិនបើប្រើកាសត្រចៀក', 'បាន គ្រប់ករណី', 'មិនបានដាច់ខាត', 'បាន តែពេលស្ទះចរាចរណ៍'],
      'correctIndex': 0, // ច្បាប់អនុញ្ញាតបើមានឧបករណ៍ជំនួយ (Hands-free)
    },
    {
      'question': 'តើខ្សែគំនូសពណ៌លឿងដាច់ៗ នៅកណ្តាលទ្រូងផ្លូវ មានន័យដូចម្តេច?',
      'answers': ['ហាមវ៉ាជែង', 'អាចវ៉ាជែងបាន', 'ផ្លូវឯកទិស', 'សម្រាប់តែរថយន្តធំ'],
      'correctIndex': 1,
    },
    {
      'question': 'តើយានយន្តណាដែលមានសិទ្ធិអាទិភាពខ្ពស់បំផុត?',
      'answers': ['រថយន្តសង្គ្រោះបន្ទាន់', 'រថយន្តពន្លត់អគ្គីភ័យ', 'ក្បួនគណៈប្រតិភូ', 'យានយន្តទាំងអស់ខាងលើ'],
      'correctIndex': 3,
    },
    {
      'question': 'តើអ្នកត្រូវពិនិត្យបច្ចេកទេសយានយន្ត (ឆៀក) សម្រាប់រថយន្តថ្មីនៅពេលណា?',
      'answers': ['១ ឆ្នាំម្តង', '២ ឆ្នាំម្តង', '៤ ឆ្នាំម្តង', 'មិនចាំបាច់ទេ'],
      'correctIndex': 1, // រថយន្តទេសចរណ៍ (២ឆ្នាំម្តង)
    },
  ];

  int currentQuestionIndex = 0;
  int score = 0;
  bool _isAnswered = false; // ដើម្បីការពារកុំឱ្យចុចស្ទួន

  void _answerQuestion(int index) {
    if (_isAnswered) return; // បើឆ្លើយហើយ មិនឱ្យចុចទៀត

    setState(() {
      _isAnswered = true;
    });

    if (index == questions[currentQuestionIndex]['correctIndex']) {
      score++;
    }

    // ទុកពេល 0.5 វិនាទី សឹមទៅសំណួរបន្ទាប់ (ដើម្បីឱ្យគេឃើញថាបានចុច)
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        if (currentQuestionIndex < questions.length - 1) {
          currentQuestionIndex++;
          _isAnswered = false; // Reset ឱ្យចុចបានវិញ
        } else {
          _showResultDialog();
        }
      });
    });
  }

  void _showResultDialog() {
    bool isPassed = score >= (questions.length * 0.7); // ជាប់បើបាន ៧០% ឡើង

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Center(
          child: Text(
            isPassed ? "អបអរសាទរ! 🎉" : "សូមព្យាយាមម្តងទៀត 😔",
            style: TextStyle(
              color: isPassed ? Colors.greenAccent : Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("បេក្ខជន: ${widget.userName}", style: TextStyle(color: textColor)),
            const SizedBox(height: 10),
            Text(
              "$score / ${questions.length}",
              style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text("ពិន្ទុសរុប", style: TextStyle(color: textColor.withOpacity(0.6))),
          ],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(ctx); // បិទ Dialog
                  Navigator.pop(context); // ត្រឡប់ទៅ Home
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white.withOpacity(0.3)),
                  foregroundColor: Colors.white,
                ),
                child: const Text("ត្រឡប់ក្រោយ"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  setState(() {
                    currentQuestionIndex = 0;
                    score = 0;
                    _isAnswered = false;
                  });
                },
                style: ElevatedButton.styleFrom(backgroundColor: accentColor),
                child: const Text("ប្រឡងម្តងទៀត", style: TextStyle(color: Colors.white)),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // គណនា Progress (0.0 ដល់ 1.0)
    double progress = (currentQuestionIndex + 1) / questions.length;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('សំណួរទី ${currentQuestionIndex + 1} / ${questions.length}'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6.0),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(Colors.greenAccent),
            minHeight: 6,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ១. ផ្នែកបង្ហាញសំណួរ (Card)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5)),
                ],
              ),
              child: Column(
                children: [
                  const Text("សំណួរ", style: TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  Text(
                    questions[currentQuestionIndex]['question'],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor, height: 1.3),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ២. ផ្នែកប៊ូតុងចម្លើយ
            Expanded(
              child: ListView.separated(
                itemCount: (questions[currentQuestionIndex]['answers'] as List).length,
                separatorBuilder: (ctx, i) => const SizedBox(height: 15),
                itemBuilder: (ctx, index) {
                  List<String> options = questions[currentQuestionIndex]['answers'];
                  List<String> labels = ['ក', 'ខ', 'គ', 'ឃ']; // Label ពីមុខ

                  return _buildAnswerButton(index, labels[index], options[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget បង្កើតប៊ូតុងចម្លើយ
  Widget _buildAnswerButton(int index, String label, String text) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _answerQuestion(index),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05), // ផ្ទៃថ្លា
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              // រង្វង់អក្សរ (ក, ខ...)
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: accentColor),
                ),
                child: Text(
                  label,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              const SizedBox(width: 15),
              // អក្សរចម្លើយ
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(fontSize: 16, color: textColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}