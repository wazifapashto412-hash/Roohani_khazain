import 'package:flutter/material.dart';
import '../app_state.dart';
import '../main.dart' show gold;
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  final AppState s;
  const SplashScreen(this.s, {super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) =>
              Directionality(textDirection: TextDirection.rtl, child: HomeScreen(widget.s)),
          transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFF053D26),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.asset('assets/images/logo.jpg',
                  width: MediaQuery.of(context).size.width * 0.78, fit: BoxFit.contain),
            ),
            const SizedBox(height: 28),
            const SizedBox(
                width: 28, height: 28,
                child: CircularProgressIndicator(color: gold, strokeWidth: 3)),
          ]),
        ),
      );
}
