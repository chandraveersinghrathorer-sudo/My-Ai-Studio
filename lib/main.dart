
import 'package:flutter/material.dart';

void main() {
  runApp(const MyAIStudioApp());
}

class MyAIStudioApp extends StatelessWidget {
  const MyAIStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My AI Studio',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF8B5CF6),
          surface: const Color(0xFF1A1D24),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '✨ My AI Studio',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0F1115),
        actions: const [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text('🪙 50'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF311042),
                    Color(0xFF8B5CF6),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pro AI Photo Studio',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Create amazing AI photos'),
                  SizedBox(height: 8),
                  Text('Portraits • Fashion • Hairstyles'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Create Your Photo',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Photo upload will be added next!'),
                    ),
                  );
                },
                icon: const Icon(Icons.add_photo_alternate),
                label: const Text('Upload Your Photo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5CF6),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'AI Templates',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const TemplateCard(
              title: 'DSLR Portrait',
              icon: Icons.camera_alt,
            ),
            const TemplateCard(
              title: 'Hairstyle Studio',
              icon: Icons.face,
            ),
            const TemplateCard(
              title: 'Luxury Fashion',
              icon: Icons.checkroom,
            ),
            const TemplateCard(
              title: 'Background Changer',
              icon: Icons.wallpaper,
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomAppBar(
        color: Color(0xFF1A1D24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.explore, color: Color(0xFF8B5CF6)),
            Icon(Icons.auto_awesome),
            Icon(Icons.folder),
            Icon(Icons.person),
          ],
        ),
      ),
    );
  }
}

class TemplateCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const TemplateCard({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1A1D24),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF8B5CF6),
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
