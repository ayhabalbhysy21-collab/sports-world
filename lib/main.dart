import 'package:flutter/material.dart';

void main() {
  runApp(const SportsWorld());
}

class SportsWorld extends StatelessWidget {
  const SportsWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SPORTS WORLD',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101820),
        primaryColor: const Color(0xFF00C878),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> sports = const [
    '⚽ كرة القدم',
    '🏀 كرة السلة',
    '🎾 التنس',
    '🏐 الكرة الطائرة',
    '🏏 الكريكيت',
    '🥊 الملاكمة',
    '🏎️ رياضة السيارات',
    '🏊 السباحة',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SPORTS WORLD',
          style: TextStyle(
            color: Color(0xFF00C878),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF17232D),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'عالم الرياضة بين يديك',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'تابع أخبار ونتائج جميع الرياضات',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF00A86B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Text(
                  'SPORTS WORLD',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'كل الرياضات في مكان واحد',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'الأقسام الرياضية',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...sports.map(
            (sport) => Card(
              color: const Color(0xFF1B2935),
              child: ListTile(
                title: Text(sport),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF00C878),
                  size: 17,
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('قريباً: $sport')),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}