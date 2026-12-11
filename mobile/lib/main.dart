import 'package:flutter/material.dart';

void main() => runApp(const PhoneSyncApp());

class PhoneSyncApp extends StatelessWidget {
  const PhoneSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PhoneSync',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6478F2)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('↔ PhoneSync')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 24),
          Text('Yangi telefon. Ma’lumotlar ham siz bilan.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  )),
          const SizedBox(height: 12),
          const Text(
            'Ma’lumotlarni ko‘chirish, zaxiralash va tiklash uchun yagona platforma.',
          ),
          const SizedBox(height: 28),
          _FeatureTile(
            icon: Icons.swap_horiz,
            title: 'Qurilmalar orasida ko‘chirish',
            subtitle: 'Funksiya ishlab chiqish rejasida.',
          ),
          _FeatureTile(
            icon: Icons.cloud_outlined,
            title: 'Shifrlangan zaxira',
            subtitle: 'Mijoz tomonida shifrlash talab qilinadi.',
          ),
          _FeatureTile(
            icon: Icons.restore,
            title: 'Ma’lumotlarni tiklash',
            subtitle: 'Funksiya ishlab chiqish rejasida.',
          ),
          const SizedBox(height: 20),
          const Text(
            'Dastlabki ilova skeleti. Hozircha haqiqiy ma’lumotlar uzatilmaydi yoki saqlanmaydi.',
            style: TextStyle(color: Colors.deepOrange),
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 30),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
