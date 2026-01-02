import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = false;
  List<String> data = [];

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      data = [];
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isLoading = false;
      data = []; // ← EMPTY
      // data = ['Registro 1', 'Registro 2']; // ← SUCCESS
    });
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (data.isEmpty) {
      return const Center(
        child: Text(
          'No hay datos disponibles',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (_, index) {
        return ListTile(
          title: Text(data[index]),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home / CRUD')),
      body: buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: fetchData,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
