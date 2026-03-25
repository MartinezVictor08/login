import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFF70F3ED), title: const Text("Smile")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const Text("Crear cuenta", style: TextStyle(fontSize: 40, color: Colors.green)),
            const SizedBox(height: 20),
            _buildField("Nombre"),
            _buildField("Apellidos"),
            _buildField("correo"),
            _buildField("Contraseña"),
            Row(
              children: [
                Expanded(child: _buildField("Nacimiento")),
                const SizedBox(width: 10),
                Expanded(child: _buildField("Sexo")),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[300], minimumSize: const Size(200, 50)),
              child: const Text("Registrarme", style: TextStyle(color: Colors.black)),
            ),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Ya tienes cuenta? Iniciar sesion"))
          ],
        ),
      ),
    );
  }

  Widget _buildField(String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(decoration: InputDecoration(hintText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
    );
  }
}