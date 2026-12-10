import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../app_state.dart';
import '../models.dart';
import '../widgets.dart';
import '../main.dart' show gold, emerald;

class EntryDetailScreen extends StatefulWidget {
  final AppState s;
  final Entry e;
  const EntryDetailScreen(this.s, this.e, {super.key});
  @override
  State<EntryDetailScreen> createState() => _EntryDetailScreenState();
}

class _EntryDetailScreenState extends State<EntryDetailScreen> {
  @override
  void initState() {
    super.initState();
    widget.s.repo.setLastRead(widget.e.id);
  }

  void _copy(String text, String msg) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String _all(Entry e) => '${e.arabic}\n\n${e.urdu}\n\n${e.reference}\n— روحانی خزائن';

  String _countText(Entry e) {
    if (e.count.isEmpty) return '';
    final t = e.recommendedTime;
    if (t == 'صبح' || t == 'شام') return '$t: ${e.count}';
    return 'تعداد: ${e.count}';
  }

  Widget _chip(String text, Color c) => Container(
        margin: const EdgeInsets.only(left: 6, bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        decoration: BoxDecoration(
            color: c.withOpacity(0.15), borderRadius: BorderRadius.circular(20),
            border: Border.all(color: c)),
        child: Text(text, style: const TextStyle(fontSize: 13, height: 1.9)),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: widget.s,
        builder: (context, _) {
          final e = widget.e, repo = widget.s.repo;
          final ar = widget.s.arabicScale, ur = widget.s.urduScale;
          final scheme = Theme.of(context).colorScheme;
          Widget sec(String h, String b, {double size = 17}) => b.isEmpty
              ? const SizedBox()
              : Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(h, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13 * ur, color: scheme.primary)),
                    Text(b, style: TextStyle(fontSize: size * ur, height: 2.0)),
                  ]));
          final countText = _countText(e);
          final timeShown = e.recommendedTime.isNotEmpty &&
              e.recommendedTime != 'صبح' && e.recommendedTime != 'شام';
          return Scaffold(
            appBar: AppBar(title: Text(e.title, style: const TextStyle(fontSize: 16)), actions: [
              IconButton(icon: Icon(repo.isFav(e.id) ? Icons.favorite : Icons.favorite_border),
                  onPressed: () async { await repo.toggleFav(e.id); setState(() {}); }),
              IconButton(icon: Icon(repo.isBookmarked(e.id) ? Icons.bookmark : Icons.bookmark_border),
                  onPressed: () async { await repo.toggleBookmark(e.id); setState(() {}); }),
              PopupMenuButton<String>(
                icon: const Icon(Icons.copy),
                onSelected: (v) {
                  if (v == 'ar') _copy(e.arabic, 'عربی متن کاپی ہو گیا');
                  if (v == 'ur') _copy(e.urdu, 'اردو ترجمہ کاپی ہو گیا');
                  if (v == 'all') _copy(_all(e), 'کاپی ہو گیا');
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'ar', child: Text('عربی کاپی کریں')),
                  PopupMenuItem(value: 'ur', child: Text('اردو ترجمہ کاپی کریں')),
                  PopupMenuItem(value: 'all', child: Text('سب کاپی کریں')),
                ],
              ),
              IconButton(icon: const Icon(Icons.share), onPressed: () => Share.share(_all(e))),
              IconButton(icon: const Icon(Icons.text_fields), onPressed: () => showTextSizeSheet(context, widget.s)),
            ]),
            body: ListView(padding: const EdgeInsets.all(16), children: [
              Wrap(children: [
                _chip(repo.chapterName(e.chapter), emerald),
                if (countText.isNotEmpty) _chip(countText, gold),
                if (timeShown) _chip('وقت: ${e.recommendedTime}', emerald),
              ]),
              Container(
                margin: const EdgeInsets.only(top: 6),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: scheme.surface, borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: gold.withOpacity(0.6))),
                child: Text(e.arabic, textAlign: TextAlign.center, textDirection: TextDirection.rtl,
                    style: TextStyle(fontFamily: 'Amiri', fontSize: 28 * ar, height: 2.2)),
              ),
              sec('اردو ترجمہ', e.urdu, size: 18),
              sec('تلفظ', e.pronunciation, size: 15),
              if (e.routine.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 14),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: gold), color: gold.withOpacity(0.08)),
                  child: Text(e.routine, style: TextStyle(fontSize: 14 * ur, height: 2.0)),
                ),
              sec('وضاحت', e.explanation, size: 15),
              sec('حوالہ', e.reference, size: 14),
              const SizedBox(height: 24),
            ]),
          );
        },
      );
}
