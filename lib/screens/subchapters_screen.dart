import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';
import '../main.dart' show gold;
import 'entry_list_screen.dart';

class SubChaptersScreen extends StatelessWidget {
  final AppState s;
  final Chapter parent;
  const SubChaptersScreen(this.s, this.parent, {super.key});
  @override
  Widget build(BuildContext context) {
    final kids = s.repo.children(parent.id);
    return Scaffold(
      appBar: AppBar(title: Text(parent.ur)),
      body: ListView.separated(
        padding: const EdgeInsets.all(10),
        itemCount: kids.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final c = kids[i];
          final n = s.repo.inChapter(c.id).length;
          return Card(
            child: ListTile(
              leading: const Icon(Icons.bookmark_border, color: gold),
              title: Text(c.ur, style: const TextStyle(height: 1.9, fontWeight: FontWeight.bold)),
              trailing: Text('$n', style: const TextStyle(fontSize: 14)),
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => EntryListScreen(s, c.ur, s.repo.inChapter(c.id)))),
            ),
          );
        },
      ),
    );
  }
}
