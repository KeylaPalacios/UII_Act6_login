import 'package:flutter/material.dart';
import 'registrarse.dart';

class LoginPantalla extends StatelessWidget {
  const LoginPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, 
        elevation: 0, 
        iconTheme: const IconThemeData(color: Colors.pink)
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            // Imagen desde tu GitHub
            Image.network(
              'https://raw.githubusercontent.com/KeylaPalacios/Act11_2dapantalla_divinebeauty/refs/heads/main/foto.jpg',
              height: 180,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.account_circle, size: 100, color: Colors.pinkAccent),
            ),
            const SizedBox(height: 20),
            const Text(
              'Iniciar sesión', 
              style: TextStyle(
                fontSize: 28, 
                fontWeight: FontWeight.bold, 
                color: Color(0xFFFF4081)
              )
            ),
            const SizedBox(height: 30),
            _campo(label: 'correo electrónico', icono: Icons.email_outlined),
            const SizedBox(height: 15),
            _campo(label: 'contraseña', icono: Icons.lock_outline, esOculto: true),
            const SizedBox(height: 40),
            
            // Botón Entrar
            ElevatedButton(
              onPressed: () {
                // Lógica para iniciar sesión
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6480),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Entrar', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
            
            const SizedBox(height: 30),
            
            // Texto de "¿No tienes una cuenta? Regístrate aquí"
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("¿No tienes una cuenta? "),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(builder: (context) => const RegistroPantalla())
                    );
                  },
                  child: const Text(
                    "Regístrate aquí", 
                    style: TextStyle(
                      color: Color(0xFFFF4081), 
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    )
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget para los campos de texto
  Widget _campo({required String label, required IconData icono, bool esOculto = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          obscureText: esOculto,
          decoration: InputDecoration(
            prefixIcon: Icon(icono, color: Colors.pinkAccent),
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }
}