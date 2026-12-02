import 'package:flutter/material.dart';

void main() {
  runApp(const ContohHeroApp());
}

class ContohHeroApp extends StatelessWidget {
  const ContohHeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh Hero',
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      home: const HalamanBerandaHero(),
    );
  }
}

class HalamanBerandaHero extends StatelessWidget {
  const HalamanBerandaHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh 3 - Hero')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Hero(
              tag: 'bola-mini',
              child: Icon(
                Icons.sports_basketball,
                size: 64,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder<void>(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const HalamanDetailHero(),
                    transitionsBuilder: (
                      context,
                      animation,
                      secondaryAnimation,
                      child,
                    ) => FadeTransition(opacity: animation, child: child),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Ke Detail'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown.shade700,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HalamanDetailHero extends StatelessWidget {
  const HalamanDetailHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Bola')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Hero(
              tag: 'bola-mini',
              child: Icon(
                Icons.sports_basketball,
                size: 128,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 24),
            const Text('Bola terbang dari Home ke sini.'),
          ],
        ),
      ),
    );
  }
}
