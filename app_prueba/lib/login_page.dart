import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading = false;
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Text(
            errorMessage!,
            style: const TextStyle(color: Colors.red, fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Iniciar sesión'),
          onPressed: () async {
            setState(() {
              isLoading = true;
              errorMessage = null;
            });

            try {
              await Future.delayed(const Duration(seconds: 2));

              // SIMULACIÓN DE BACKEND
              bool backendActivo = true; // ← pon false para probar ERROR

              if (!backendActivo) {
                throw Exception('Servidor apagado');
              }

              Navigator.pushReplacementNamed(context, '/home');
            } catch (e) {
              setState(() {
                errorMessage = 'No se pudo conectar al servidor';
              });
            } finally {
              setState(() {
                isLoading = false;
              });
            }
          },
        ),
      ),
    );
  }
}
