import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home / CRUD')),
      body: const Center(
        child: Text(
          'Sesión iniciada correctamente',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
