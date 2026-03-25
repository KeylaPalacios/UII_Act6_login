import 'package:flutter/material.dart';
import 'login.dart';
import 'registrarse.dart';

class InicioPantalla extends StatelessWidget {
  const InicioPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Cambiamos Image.asset por Image.network para cargar desde el link
              Image.network(
                'https://raw.githubusercontent.com/KeylaPalacios/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/FLOR.JPG',
                height: 180,
                // Esto muestra un icono de carga mientras baja la imagen
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                // Esto muestra un icono de error si el link falla o no hay internet
                errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.filter_vintage, size: 80, color: Colors.pinkAccent),
              ),
              const SizedBox(height: 20),
              const Text(
                'DivineBeauty',
                style: TextStyle(
                  fontSize: 36, 
                  fontWeight: FontWeight.bold, 
                  color: Color(0xFFFF708D)
                ),
              ),
              const Text(
                'Tu belleza, nuestra inspiración', 
                style: TextStyle(color: Colors.pinkAccent, fontSize: 16)
              ),
              const SizedBox(height: 60),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => const LoginPantalla())
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6480),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Iniciar sesión', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
              const SizedBox(height: 15),
              OutlinedButton(
                onPressed: () => Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => const RegistroPantalla())
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFFF6480), width: 2),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Registrarse', style: TextStyle(fontSize: 18, color: Color(0xFFFF6480))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}