import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // ការកំណត់ហ្គេម
  final int laneCount = 4; // ចំនួនគន្លងផ្លូវ
  double carPosition = 0.0; // ទីតាំងឡាន (-1 ដល់ 1)
  double speed = 0.01; // ល្បឿនចាប់ផ្តើម
  int score = 0;
  bool isPlaying = false;

  // បញ្ជីឡានសត្រូវ
  List<EnemyCar> enemies = [];
  Timer? gameLoop;

  // ពណ៌
  final Color roadColor = const Color(0xFF2C3E50);
  final Color playerColor = Colors.yellowAccent;

  @override
  void dispose() {
    gameLoop?.cancel();
    super.dispose();
  }

  void startGame() {
    setState(() {
      score = 0;
      speed = 0.01;
      enemies.clear();
      isPlaying = true;
      carPosition = 0.0;
    });

    // Game Loop (ដំណើរការរៀងរាល់ 16ms ~ 60FPS)
    gameLoop = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      updateGame();
    });
  }

  void updateGame() {
    setState(() {
      // ១. បង្កើនល្បឿនតិចៗ
      speed += 0.00001;
      score++;

      // ២. បង្កើតឡានសត្រូវថ្មី (Random)
      if (Random().nextDouble() < 0.02) {
        // 0.02 គឺជាអត្រាដែលឡានចេញមក (2% ក្នុងមួយ Frame)
        double lane = -1.0 + (Random().nextInt(laneCount) * (2.0 / (laneCount - 1)));
        enemies.add(EnemyCar(x: lane, y: -1.2, color: _getRandomColor()));
      }

      // ៣. ធ្វើចលនាឡានសត្រូវ
      for (var enemy in enemies) {
        enemy.y += speed;
      }

      // ៤. លុបឡានដែលហួសអេក្រង់
      enemies.removeWhere((enemy) => enemy.y > 1.5);

      // ៥. ពិនិត្យការប៉ះទង្គិច (Collision Detection)
      checkCollision();
    });
  }

  void checkCollision() {
    for (var enemy in enemies) {
      // ពិនិត្យថាឡានសត្រូវមកដល់ជិតឡានយើងឬនៅ (y > 0.8)
      // និងពិនិត្យថាវានៅគន្លងជាមួយគ្នាឬអត់ (absolute difference < 0.3)
      if (enemy.y > 0.8 && enemy.y < 1.2 && (carPosition - enemy.x).abs() < 0.3) {
        gameOver();
      }
    }
  }

  void gameOver() {
    gameLoop?.cancel();
    setState(() {
      isPlaying = false;
    });
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("ចប់ហ្គេម! 💥", style: TextStyle(color: Colors.red)),
        content: Text("ពិន្ទុរបស់អ្នកគឺ: $score", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // បិទ Dialog
              Navigator.pop(context); // ចាកចេញពីហ្គេម
            },
            child: const Text("ចាកចេញ"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              startGame();
            },
            child: const Text("លេងម្តងទៀត"),
          )
        ],
      ),
    );
  }

  Color _getRandomColor() {
    List<Color> colors = [Colors.red, Colors.blue, Colors.green, Colors.purple, Colors.orange];
    return colors[Random().nextInt(colors.length)];
  }

  // មុខងារបញ្ជាឡាន (អូសឆ្វេងស្តាំ)
  void moveCar(DragUpdateDetails details) {
    setState(() {
      carPosition += details.delta.dx * 0.005;
      // កុំឱ្យឡានចេញក្រៅផ្លូវ
      if (carPosition > 1.0) carPosition = 1.0;
      if (carPosition < -1.0) carPosition = -1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("High Score: $score"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GestureDetector(
        onHorizontalDragUpdate: moveCar, // ចាប់ចលនាអូស
        child: Stack(
          children: [
            // ១. ផ្លូវថ្នល់
            Center(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: roadColor,
                child: Stack(
                  children: [
                    // គន្លងផ្លូវ (Lines)
                    ...List.generate(laneCount - 1, (index) {
                      double leftPos = (index + 1) * (MediaQuery.of(context).size.width / laneCount);
                      return Positioned(
                        left: leftPos,
                        top: 0,
                        bottom: 0,
                        child: Container(width: 2, color: Colors.white.withOpacity(0.2)),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // ២. ឡានសត្រូវ (Enemies)
            ...enemies.map((enemy) {
              return AnimatedAlign(
                duration: const Duration(milliseconds: 0),
                alignment: Alignment(enemy.x, enemy.y),
                child: Container(
                  width: 50,
                  height: 90,
                  decoration: BoxDecoration(
                    color: enemy.color,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 5)],
                  ),
                  child: const Icon(Icons.directions_car, color: Colors.white),
                ),
              );
            }),

            // ៣. ឡានរបស់អ្នក (Player)
            Align(
              alignment: Alignment(carPosition, 0.9), // 0.9 គឺនៅខាងក្រោម
              child: Container(
                width: 50,
                height: 90,
                decoration: BoxDecoration(
                  color: playerColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [BoxShadow(color: playerColor.withOpacity(0.5), blurRadius: 10)],
                ),
                child: const Icon(Icons.local_taxi, color: Colors.black),
              ),
            ),

            // ៤. ផ្ទាំងចាប់ផ្តើម
            if (!isPlaying)
              Container(
                color: Colors.black87,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.videogame_asset, size: 80, color: Colors.white),
                      const SizedBox(height: 20),
                      const Text("HIGHWAY DODGE", style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      const Text("អូសឆ្វេងស្តាំ ដើម្បីគេចឡាន", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: startGame,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          backgroundColor: Colors.blueAccent,
                        ),
                        child: const Text("ចាប់ផ្តើមលេង", style: TextStyle(fontSize: 20)),
                      )
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Model សម្រាប់ឡានសត្រូវ
class EnemyCar {
  double x;
  double y;
  Color color;
  EnemyCar({required this.x, required this.y, required this.color});
}