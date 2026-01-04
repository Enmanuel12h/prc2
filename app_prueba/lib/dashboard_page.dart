import 'package:flutter/material.dart';
import 'services/data_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  void recargar() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final resumen = DataService.obtenerResumen();

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add_credential');
          recargar(); // 👈 CLAVE
        },
        child: const Icon(Icons.add),
      ),
      body: resumen.isEmpty
          ? const Center(
              child: Text(
                'No hay cuentas registradas',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: resumen.map((r) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(
                      r['plataforma'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Total: ${r['total']}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/credentials',
                        arguments: r['plataforma'],
                      );
                    },
                  ),
                );
              }).toList(),
            ),
    );
  }
}
