import 'package:flutter/material.dart';
import 'niche_app_logo.dart';

void main() {
  runApp(const NicheApps());
}

class NicheApps extends StatelessWidget {
  const NicheApps({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NICHE APPS',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006A4E)),
        useMaterial3: true,
      ),
      home: const NicheHomeScreen(),
    );
  }
}

class NicheHomeScreen extends StatelessWidget {
  const NicheHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NICHE APPS'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NicheAppLogo(size: 84),
            SizedBox(height: 16),
            Text(
              'NICHE APPS',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text(
              'বাংলাদেশের সব প্রয়োজন, এখন এক অ্যাপেই।',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
