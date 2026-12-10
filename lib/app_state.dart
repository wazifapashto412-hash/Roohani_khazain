import 'package:flutter/material.dart';
import 'repository.dart';

class AppState extends ChangeNotifier {
  final Repository repo;
  AppState(this.repo) {
    dark = repo.prefs.getBool('dark') ?? false;
    arabicScale = repo.prefs.getDouble('arabicScale') ?? 1.0;
    urduScale = repo.prefs.getDouble('urduScale') ?? 1.0;
  }
  bool dark = false;
  double arabicScale = 1.0;
  double urduScale = 1.0;
  void setDark(bool v) { dark = v; repo.prefs.setBool('dark', v); notifyListeners(); }
  void setArabic(double v) { arabicScale = v; repo.prefs.setDouble('arabicScale', v); notifyListeners(); }
  void setUrdu(double v) { urduScale = v; repo.prefs.setDouble('urduScale', v); notifyListeners(); }
}
