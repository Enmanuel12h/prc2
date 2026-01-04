import 'package:flutter/material.dart';
import 'services/data_service.dart';

class AddCredentialPage extends StatefulWidget {
  const AddCredentialPage({super.key});

  @override
  State<AddCredentialPage> createState() => _AddCredentialPageState();
}

class _AddCredentialPageState extends State<AddCredentialPage> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final platCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  void guardar() {
    DataService.agregarCredencial(
      userCtrl.text,
      passCtrl.text,
      platCtrl.text,
      descCtrl.text,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar credencial')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: 'Usuario',
              items: const [
                DropdownMenuItem(value: 'Usuario', child: Text('Usuario')),
                DropdownMenuItem(value: 'Correo', child: Text('Correo')),
              ],
              onChanged: (_) {},
              decoration: const InputDecoration(labelText: 'Tipo de inicio'),
            ),
            const SizedBox(height: 12),
            TextField(controller: userCtrl, decoration: const InputDecoration(labelText: 'Usuario / Correo')),
            const SizedBox(height: 12),
            TextField(controller: passCtrl, decoration: const InputDecoration(labelText: 'Contraseña')),
            const SizedBox(height: 12),
            TextField(controller: platCtrl, decoration: const InputDecoration(labelText: 'Plataforma')),
            const SizedBox(height: 12),
            TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Descripción')),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: guardar, child: const Text('Guardar')),
          ],
        ),
      ),
    );
  }
}
