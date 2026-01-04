import 'package:flutter/material.dart';
import 'services/data_service.dart';

class CredentialsPage extends StatelessWidget {
  const CredentialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final plataforma = ModalRoute.of(context)!.settings.arguments as String;
    final lista = DataService.obtenerPorPlataforma(plataforma);

    return Scaffold(
      appBar: AppBar(title: Text(plataforma)),
      body: ListView(
        children: lista.map((c) {
          return ListTile(
            leading: const Icon(Icons.vpn_key),
            title: Text(c['user']!),
            subtitle: Text(c['description']!),
          );
        }).toList(),
      ),
    );
  }
}
