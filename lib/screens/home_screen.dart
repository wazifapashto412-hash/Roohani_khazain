import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';
import '../main.dart' show emerald, gold;
import 'entry_list_screen.dart';
import 'entry_detail_screen.dart';
import 'search_screen.dart';

const _icons = <int, IconData>{
  1: Icons.menu_book, 2: Icons.front_hand, 31: Icons.wb_sunny, 32: Icons.nights_stay,
  4: Icons.auto_awesome, 5: Icons.restart_alt, 6: Icons.star, 7: Icons.account_balance_wallet,
  8: Icons.healing, 9: Icons.family_restroom, 10: Icons.shield, 11: Icons.mosque,
  12: Icons.flight, 13: Icons.people, 14: Icons.more_horiz,
};

class HomeScreen extends StatelessWidget {
  final AppState s;
  const HomeScreen(this.s, {super.key});

  @override
  Widget build(BuildContext context) {
    final repo = s.repo;
    final daily = repo.daily();
    final last = repo.lastRead();
    return Scaffold(
      appBar: AppBar(
        title: const Text('روحانی خزائن'),
        actions: [
          IconButton(icon: const Icon(Icons.search), tooltip: 'تلاش',
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SearchScreen(s)))),
          IconButton(icon: const Icon(Icons.favorite), tooltip: 'پسندیدہ',
              onPressed: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => EntryListScreen(s, 'پسندیدہ', repo.favorites())))),
          IconButton(icon: Icon(s.dark ? Icons.light_mode : Icons.dark_mode), tooltip: 'تھیم',
              onPressed: () => s.setDark(!s.dark)),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        ClipRRect(borderRadius: BorderRadius.circular(16),
            child: Image.asset('assets/images/logo.jpg', height: 170, fit: BoxFit.cover)),
        const SizedBox(height: 6),
        const Center(child: Text('مولانا جواد علی صاحب', style: TextStyle(height: 1.8))),
        Card(child: ListTile(
          leading: const Icon(Icons.today, color: gold),
          title: const Text('آج کی دعا'), subtitle: Text(daily.title),
          onTap: () => _open(context, daily))),
        if (last != null)
          Card(child: ListTile(
            leading: const Icon(Icons.bookmark, color: gold),
            title: const Text('پڑھنا جاری رکھیں'), subtitle: Text(last.title),
            onTap: () => _open(context, last))),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.25,
          children: repo.chapters.map((c) {
            final n = repo.inChapter(c.id).length;
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => EntryListScreen(s, c.ur, repo.inChapter(c.id)))),
              child: Ink(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF0B5D3B), Color(0xFF127A4F)],
                      begin: Alignment.topRight, end: Alignment.bottomLeft),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: gold, width: 1.2)),
                padding: const EdgeInsets.all(10),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(_icons[c.id] ?? Icons.book, color: gold, size: 32),
                  const SizedBox(height: 4),
                  Text(c.ur, textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.9, fontWeight: FontWeight.bold)),
                  Text(n == 0 ? 'جلد آ رہا ہے' : '$n اندراجات',
                      style: const TextStyle(color: Color(0xFFFAF5E6), fontSize: 11, height: 1.8)),
                ]),
              ),
            );
          }).toList(),
        ),
        const Padding(
          padding: EdgeInsets.all(12),
          child: Text('مواد پر عالمِ دین سے نظرِ ثانی (تصدیق) باقی ہے۔',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 11, height: 1.8)),
        ),
      ]),
    );
  }

  void _open(BuildContext c, Entry e) =>
      Navigator.push(c, MaterialPageRoute(builder: (_) => EntryDetailScreen(s, e)));
}
