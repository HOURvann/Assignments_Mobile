import 'package:flutter/material.dart';
import 'pdf_viewer_screen.dart';
import 'home_screen.dart';

// Model កែសម្រួល (លែងត្រូវការ pdfUrl)
class LegalDocument {
  final String title;
  final String year;
  final bool isFavorite;

  LegalDocument({
    required this.title,
    required this.year,
    this.isFavorite = false,
  });
}

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final Color bgColor = const Color(0xFF161E31);

  // ទិន្នន័យ Demo
  final List<LegalDocument> _documents = [
    LegalDocument(title: "ច្បាប់ស្តីពី\nចរាចរណ៍ផ្លូវគោក", year: "២០២៤", isFavorite: true),
    LegalDocument(title: "អនុក្រឹត្យ\nពិន័យអន្តរការណ៍", year: "២០២០"),
    LegalDocument(title: "ច្បាប់ស្តីពី\nការដឹកជញ្ជូន", year: "២០១៩"),
    LegalDocument(title: "សេចក្តីណែនាំ\nសុវត្ថិភាព", year: "២០២៣"),
    LegalDocument(title: "ឯកសារ\nបណ្តុះបណ្តាល", year: "២០២២"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // ប្រើកូដនេះដើម្បីទៅ Homepage ហើយលុប History ចាស់ចោល (កុំឱ្យចុច Back មកវិញបាន)
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
            );
          },
        ),
        title: const Text("បណ្ណាល័យច្បាប់", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: _documents.length,
        itemBuilder: (context, index) {
          return _buildBookCard(_documents[index]);
        },
      ),
    );
  }

  Widget _buildBookCard(LegalDocument document) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            // ផ្ទៃសៀវភៅ
            Container(
              width: double.infinity,
              height: double.infinity,
              color: const Color(0xFFFFD700), // ពណ៌លឿង
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.gavel, size: 40, color: Colors.black54),
                  const SizedBox(height: 10),
                  Text(
                    document.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'KhmerOSMoul',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text("ឆ្នាំ៖ ${document.year}", style: const TextStyle(fontSize: 10, color: Colors.black54)),
                ],
              ),
            ),

            // Favorite
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: Color(0xFF161E31), shape: BoxShape.circle),
                child: Icon(
                  document.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),

            // Download (Demo)
            Positioned(
              bottom: 8,
              left: 8,
              child: GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("មុខងារនេះសម្រាប់តែ Demo ប៉ុណ្ណោះ!")),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(color: Color(0xFF161E31), shape: BoxShape.circle),
                  child: const Icon(Icons.download_rounded, color: Colors.white, size: 18),
                ),
              ),
            ),

            // Read Now (ទៅកាន់ផ្ទាំង Demo)
            Positioned(
              bottom: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PdfViewerScreen(
                        title: document.title.replaceAll("\n", " "),
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF161E31),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Read now",
                    style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}