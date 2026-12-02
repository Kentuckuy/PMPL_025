import 'package:flutter/material.dart';

void main() {
  runApp(const ContohImplicitApp());
}

class ContohImplicitApp extends StatelessWidget {
  const ContohImplicitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animasi Implicit',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HalamanImplicit(),
    );
  }
}

class HalamanImplicit extends StatefulWidget {
  const HalamanImplicit({super.key});

  @override
  State<HalamanImplicit> createState() => _HalamanImplicitState();
}

class _HalamanImplicitState extends State<HalamanImplicit> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh 1 - Implicit')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Ketuk kotak. AnimatedContainer menghaluskan perubahan '
                'properti saat state berubah.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: () => setState(() => selected = !selected),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  width: selected ? 200 : 120,
                  height: selected ? 200 : 120,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? Colors.indigo : Colors.amber,
                    borderRadius: BorderRadius.circular(selected ? 32 : 16),
                  ),
                  child: Text(
                    selected ? 'Aktif' : 'Tap saya',
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
