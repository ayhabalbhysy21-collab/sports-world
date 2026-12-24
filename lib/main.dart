
import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
const String apiBaseUrl =
    'https://sports-world-api.ehab-20albohisi.workers.dev';
void main() {
  runApp(const SportsWorld());
}

const Color bg = Color(0xFF101820);
const Color panel = Color(0xFF1B2935);
const Color green = Color(0xFF00C878);

class SportsWorld extends StatelessWidget {
  const SportsWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SPORTS WORLD',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.dark(
          primary: green,
          secondary: green,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> sports = const [
    {'name': 'كرة القدم', 'icon': Icons.sports_soccer},
    {'name': 'كرة السلة', 'icon': Icons.sports_basketball},
    {'name': 'التنس', 'icon': Icons.sports_tennis},
    {'name': 'الكرة الطائرة', 'icon': Icons.sports_volleyball},
    {'name': 'الكريكيت', 'icon': Icons.sports_cricket},
    {'name': 'الملاكمة', 'icon': Icons.sports_mma},
    {'name': 'رياضة السيارات', 'icon': Icons.directions_car},
    {'name': 'السباحة', 'icon': Icons.pool},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SPORTS WORLD',
          style: TextStyle(
            color: green,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: panel,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 15),
          const Text(
            'عالم الرياضة بين يديك',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'كل أخبار ونتائج الرياضة في مكان واحد',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00A86B), Color(0xFF087B68)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Icon(Icons.emoji_events, size: 42),
                SizedBox(height: 10),
                Text(
                  'SPORTS WORLD',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('كل الرياضات في مكان واحد'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'الأقسام الرياضية',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...sports.map((sport) {
            return Card(
              color: panel,
              child: ListTile(
                leading: Icon(sport['icon'], color: green, size: 28),
                title: Text(sport['name']),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: green,
                  size: 17,
                ),
                onTap: () {
                  if (sport['name'] == 'كرة القدم') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FootballPage(),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('قريباً: ${sport['name']}'),
                      ),
                    );
                  }
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class FootballPage extends StatelessWidget {
  const FootballPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: panel,
          title: const Text(
            'كرة القدم ⚽',
            style: TextStyle(
              color: green,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: const TabBar(
            indicatorColor: green,
            labelColor: green,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'الأخبار'),
              Tab(text: 'المباريات'),
              Tab(text: 'الدوريات'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            NewsTab(),
            MatchesTab(),
            LeaguesTab(),
          ],
        ),
      ),
    );
  }
}

class NewsTab extends StatelessWidget {
  const NewsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final news = [
      'آخر أخبار كرة القدم العالمية',
      'أبرز أخبار سوق الانتقالات',
      'تحليلات وأحداث المباريات',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'أحدث الأخبار',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...news.map(
          (item) => Card(
            color: panel,
            child: ListTile(
              leading: const Icon(Icons.article, color: green),
              title: Text(item),
              subtitle: const Text('سيتم ربط الأخبار بمصدر حقيقي لاحقاً'),
            ),
          ),
        ),
      ],
    );
  }
}


class MatchesTab extends StatefulWidget {
  const MatchesTab({super.key});

  @override
  State<MatchesTab> createState() => _MatchesTabState();
}

class _MatchesTabState extends State<MatchesTab> {
  late Future<List<dynamic>> matchesFuture;

  @override
  void initState() {
    super.initState();
    matchesFuture = fetchFixtures();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'المباريات والنتائج',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        FutureBuilder<List<dynamic>>(
          future: matchesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(),
                ),
              );
            }

            if (snapshot.hasError) {
              return const Center(
                child: Text(
                  'تعذر تحميل المباريات. حاول لاحقاً.',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final matches = snapshot.data ?? [];

            if (matches.isEmpty) {
              return const Center(
                child: Text(
                  'لا توجد مباريات اليوم',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            return Column(
              children: matches.map((match) {
                final home = match['teams']?['home'];
                final away = match['teams']?['away'];
                final goals = match['goals'];
                final status = match['fixture']?['status'];

                final homeName =
                    home?['name']?.toString() ?? 'الفريق المضيف';
                final awayName =
                    away?['name']?.toString() ?? 'الفريق الضيف';

                final homeLogo = home?['logo']?.toString() ?? '';
                final awayLogo = away?['logo']?.toString() ?? '';

                final homeGoals = goals?['home']?.toString() ?? '-';
                final awayGoals = goals?['away']?.toString() ?? '-';

                final statusShort =
                    status?['short']?.toString() ?? '';

                final elapsed = status?['elapsed'];

                String matchStatus;

                if (statusShort == 'FT' ||
                    statusShort == 'AET' ||
                    statusShort == 'PEN') {
                  matchStatus = 'انتهت';
                } else if (statusShort == 'LIVE' ||
                    statusShort == '1H' ||
                    statusShort == '2H' ||
                    statusShort == 'HT' ||
                    statusShort == 'ET') {
                  matchStatus = 'مباشر ${elapsed ?? ""}';
                } else if (statusShort == 'NS') {
                  matchStatus = 'لم تبدأ';
                } else {
                  matchStatus = status?['long']?.toString() ?? 'غير محدد';
                }

                return Card(
                  color: panel,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        Text(
                          match['league']?['name']?.toString() ?? '',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 14),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  if (homeLogo.isNotEmpty)
                                    Image.network(
                                      homeLogo,
                                      width: 38,
                                      height: 38,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.shield),
                                    ),
                                  const SizedBox(height: 6),
                                  Text(
                                    homeName,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Column(
                              children: [
                                Text(
                                  '$homeGoals - $awayGoals',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  matchStatus,
                                  style: TextStyle(
                                    color: statusShort == 'NS'
                                        ? Colors.white70
                                        : green,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),

                            Expanded(
                              child: Column(
                                children: [
                                  if (awayLogo.isNotEmpty)
                                    Image.network(
                                      awayLogo,
                                      width: 38,
                                      height: 38,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.shield),
                                    ),
                                  const SizedBox(height: 6),
                                  Text(
                                    awayName,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}


class MatchCard extends StatelessWidget {
  final String home;
  final String away;

  const MatchCard({
    super.key,
    required this.home,
    required this.away,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(home, textAlign: TextAlign.center),
            ),
            const Text(
              'VS',
              style: TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Text(away, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}

class LeaguesTab extends StatelessWidget {
  const LeaguesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final leagues = [
      'الدوري الإسباني',
      'الدوري الإنجليزي',
      'الدوري الإيطالي',
      'الدوري الألماني',
      'الدوري الفرنسي',
      'دوري أبطال أوروبا',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'البطولات والدوريات',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...leagues.map(
          (league) => Card(
            color: panel,
            child: ListTile(
              leading: const Icon(Icons.emoji_events, color: green),
              title: Text(league),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
        ),
      ],
    );
  }
}
Future<List<dynamic>> fetchFixtures() async {
  final now = DateTime.now();
  final date =
      '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

  final client = HttpClient();

  try {
    final uri = Uri.parse('$apiBaseUrl/fixtures?date=$date');
    final request = await client.getUrl(uri);
    final response = await request.close();

    final body = await response.transform(utf8.decoder).join();

    if (response.statusCode != 200) {
      throw Exception('فشل جلب المباريات: ${response.statusCode}');
    }

    final data = jsonDecode(body);

    return data['response'] as List<dynamic>;
  } finally {
    client.close();
  }
}