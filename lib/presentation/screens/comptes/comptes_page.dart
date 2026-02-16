import 'package:flutter/material.dart';

class ComptePage extends StatelessWidget {
  const ComptePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Compte'),
        backgroundColor: const Color.fromARGB(255, 160, 12, 146),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Paramètres du compte'),
      ),
    );
  }
}