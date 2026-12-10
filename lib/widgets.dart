import 'package:flutter/material.dart';
import 'app_state.dart';

void showTextSizeSheet(BuildContext context, AppState s) {
  showModalBottomSheet(
    context: context,
    builder: (_) => ListenableBuilder(
      listenable: s,
      builder: (_, __) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('عربی متن کا سائز', style: TextStyle(height: 1.8)),
            Slider(value: s.arabicScale, min: 0.8, max: 2.0, divisions: 12, onChanged: s.setArabic),
            const Text('اردو متن کا سائز', style: TextStyle(height: 1.8)),
            Slider(value: s.urduScale, min: 0.8, max: 2.0, divisions: 12, onChanged: s.setUrdu),
          ]),
        ),
      ),
    ),
  );
}
