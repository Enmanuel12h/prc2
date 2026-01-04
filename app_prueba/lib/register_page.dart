import 'package:flutter/material.dart';
import 'services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final userCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? msg;

  void register() {
    if (!emailCtrl.text.contains('@')) {
      setState(() => msg = 'Ingrese un correo válido');
      return;
    }
    if (passCtrl.text.length < 6) {
      setState(() => msg = 'La contraseña debe tener al menos 6 caracteres');
      return;
    }

    final ok = AuthService.register(
      userCtrl.text,
      emailCtrl.text,
      passCtrl.text,
    );

    setState(() {
      msg = ok ? 'Registro exitoso' : 'Usuario ya existe';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: userCtrl, decoration: const InputDecoration(labelText: 'Usuario')),
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Correo')),
            TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: register, child: const Text('Registrar')),
            if (msg != null) Text(msg!),
          ],
        ),
      ),
    );
  }
}
