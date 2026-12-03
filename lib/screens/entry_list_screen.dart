import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';
import 'entry_detail_screen.dart';

class EntryListScreen extends StatefulWidget {
  final AppState s; final String title; final List<Entry> items;
  const EntryListScreen(this.s, this.title, this.items, {super.key});
  @override
  State<EntryListScreen> createState() => _EntryListScreenState();
}

class _EntryListScreenState extends State<EntryListScreen> {
  String q = '';
  @override
  Widget build(BuildContext context) {
    final nq = normalize(q.trim());
    final shown = nq.isEmpty ? widget.items
        : widget.items.where((e) => normalize('${e.title} ${e.arabic} ${e.urdu} ${e.pronunciation}').contains(nq)).toList();
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: widget.items.isEmpty
          ? const Center(child: Text('اس باب میں ابھی مواد شامل نہیں کیا گیا۔'))
          : Column(children: [
              if (widget.items.length > 8)
                Padding(padding: const EdgeInsets.all(8), child: TextField(
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.search),
                      hintText: 'اس باب میں تلاش کریں', border: OutlineInputBorder()),
                  onChanged: (v) => setState(() => q = v))),
              if (widget.title.contains('اسمائے'))
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: Text('یہ فہرست مشہور ترتیب کے مطابق ہے۔ ناموں کی تعیین میں علماء کے درمیان اختلاف پایا جاتا ہے۔',
                      textAlign: TextAlign.center, style: TextStyle(fontSize: 12, height: 1.9)),
                ),
              Expanded(child: ListView.separated(
                itemCount: shown.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final e = shown[i];
                  return ListTile(
                    title: Text(e.title, style: const TextStyle(height: 1.8)),
                    subtitle: Text(e.sourceType == 'names' ? e.urdu : e.reference),
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => EntryDetailScreen(widget.s, e))));
                })),
            ]),
    );
  }
}
