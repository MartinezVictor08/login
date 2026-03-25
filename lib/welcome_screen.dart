import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD1EBE3),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://raw.githubusercontent.com/MartinezVictor08/imaaa/refs/heads/main/images%20(1).jfif', height: 150), // Reemplazar por tu asset
            const SizedBox(height: 20),
            const Text("Smile Dental", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            const SizedBox(height: 20),
            const Text(
              "Gestiona tus citas, consulta tratamientos y mantén tu sonrisa perfecta con Smile Dental.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/login'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[400], minimumSize: const Size(200, 50)),
              child: const Text("Iniciar sesión", style: TextStyle(color: Colors.black)),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[400], minimumSize: const Size(200, 50)),
              child: const Text("Iniciar sesión Admin", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}