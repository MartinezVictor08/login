import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF70F3ED),
        // CAMBIO: Usamos un icono de salud estándar para evitar errores de caracteres
        leading: const Icon(Icons.medical_services, color: Colors.white), 
        title: const Text("Smile", style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.account_circle, size: 35, color: Colors.black)
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(40),
          child: Container(
            color: const Color(0xFF4CB9CC),
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Inicio", style: TextStyle(fontSize: 12)),
                Text("Contacto", style: TextStyle(fontSize: 12)),
                Text("Doctores", style: TextStyle(fontSize: 12)),
                Text("Cita", style: TextStyle(fontSize: 12)),
                Text("Historial", style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView( // Recomendado para que no haya error de overflow con el teclado
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Inciar Sesion", 
                style: TextStyle(fontSize: 40, color: Colors.green, fontWeight: FontWeight.bold)
              ),
              const SizedBox(height: 30),
              TextField(
                decoration: InputDecoration(
                  hintText: "Correo", 
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                )
              ),
              const SizedBox(height: 20),
              TextField(
                obscureText: true, 
                decoration: InputDecoration(
                  hintText: "Contraseña", 
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                )
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // Aquí irá tu lógica de Firebase
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7DBFFF), // Color azul claro de tu imagen
                  minimumSize: const Size(150, 45)
                ),
                child: const Text("Iniciar sesion", style: TextStyle(color: Colors.black)),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/register'),
                child: const Text(
                  "No tienes cuenta? Registrarse",
                  style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}