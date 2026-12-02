import 'package:flutter/material.dart';

void main() {
  runApp(const ContohEksplisitApp());
}

class ContohEksplisitApp extends StatelessWidget {
  const ContohEksplisitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animasi Eksplisit',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HalamanEksplisit(),
    );
  }
}

class HalamanEksplisit extends StatefulWidget {
  const HalamanEksplisit({super.key});

  @override
  State<HalamanEksplisit> createState() => _HalamanEksplisitState();
}

class _HalamanEksplisitState extends State<HalamanEksplisit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scale = Tween<double>(
      begin: 0.5,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh 2 - Eksplisit')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'AnimationController dan Tween mengatur animasi secara manual.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            AnimatedBuilder(
              animation: _scale,
              builder: (context, child) =>
                  Transform.scale(scale: _scale.value, child: child),
              child: const Icon(Icons.star, size: 96, color: Colors.teal),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: () => _controller.forward(from: 0),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Mainkan animasi'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.teal.shade800,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
