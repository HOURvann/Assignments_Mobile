import 'package:flutter/material.dart';

class TheoryScreen extends StatelessWidget {
  const TheoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ពណ៌ Background (Gradient ពណ៌ស្វាយដិត ដូចរូប)
    final Color bgColorTop = const Color(0xFF2E1C45); // ស្វាយចាស់
    final Color bgColorBottom = const Color(0xFF181828); // ទឹកប៊ិចចាស់

    // ទិន្នន័យនៃមេរៀននីមួយៗ
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'ច្បាប់ចរាចរណ៍ផ្លូវគោក',
        'icon': Icons.traffic,
        'color': Colors.white
      },
      {
        'title': 'ផ្លាកសញ្ញាចរាចរណ៍',
        'icon': Icons.remove_circle_outline, // ឬ Icons.block
        'color': Colors.white
      },
      {
        'title': 'សិទ្ធិអាទិភាព',
        'icon': Icons.diamond_outlined, // តំណាងឱ្យផ្លាកសញ្ញា
        'color': Colors.white
      },
      {
        'title': 'ជំនាញបើកបរ',
        'icon': Icons.drive_eta, // រូបចង្កូតឡាន
        'color': Colors.white
      },
      {
        'title': 'បច្ចេកទេសយានយន្ត',
        'icon': Icons.car_repair, // រូបឡានមានសោរ
        'color': Colors.white
      },
      {
        'title': 'សង្គ្រោះបន្ទាន់',
        'icon': Icons.medical_services_outlined, // រូបកាកបាទ
        'color': Colors.white
      },
      {
        'title': 'ការដឹកមនុស្ស និងទំនិញ',
        'icon': Icons.local_shipping_outlined, // រូបឡានដឹក
        'color': Colors.white
      },
      {
        'title': 'ចំណេះដឹងទូទៅ',
        'icon': Icons.menu_book, // រូបសៀវភៅ
        'color': Colors.white
      },
    ];

    return Scaffold(
      extendBodyBehindAppBar: true, // ឱ្យ Background លាតដល់លើ
      appBar: AppBar(
        title: const Text("ទ្រឹស្តីនៃការបើកបរ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_circle_left_outlined, color: Colors.white, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // រូប Profile តូចនៅខាងស្តាំ (Optional)
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.2),
              child: const Icon(Icons.person, color: Colors.white),
            ),
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [bgColorTop, bgColorBottom],
          ),
          // អាចដាក់រូប Background ពីក្រោយស្រាលៗបើមាន
          // image: DecorationImage(image: AssetImage('assets/bg_pattern.png'), fit: BoxFit.cover, opacity: 0.1),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // មួយជួរមាន ២
            childAspectRatio: 1.1, // កម្ពស់ធៀបនឹងទទឹង (ធ្វើឱ្យប្រអប់ការ៉េល្មម)
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            return _buildMenuCard(menuItems[index]);
          },
        ),
      ),
    );
  }

  Widget _buildMenuCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05), // ផ្ទៃថ្លាៗ
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // ដាក់ Navigator ទៅមេរៀនលម្អិតនៅទីនេះ
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon ធំ
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(item['icon'], size: 40, color: item['color']),
              ),
              const SizedBox(height: 15),
              // អក្សរ
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  item['title'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}