import 'package:flutter/material.dart';

class RegistroPantalla extends StatelessWidget {
  const RegistroPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, iconTheme: const IconThemeData(color: Colors.pink)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Crear cuenta', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFFF4081))),
            const SizedBox(height: 20),
            _campoReg('Nombre(s)', Icons.person_outline),
            _campoReg('Apellido', Icons.people_outline),
            _campoReg('Fecha de nacimiento', Icons.calendar_today_outlined),
            _campoReg('Correo electrónico', Icons.email_outlined),
            _campoReg('Teléfono', Icons.phone_outlined),
            _campoReg('Dirección', Icons.location_on_outlined),
            _campoReg('Contraseña', Icons.lock_outline, esOculto: true),
            _campoReg('Confirmar contraseña', Icons.lock_outline, esOculto: true),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6480),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Entrar', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _campoReg(String label, IconData icono, {bool esOculto = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 5),
          TextField(
            obscureText: esOculto,
            decoration: InputDecoration(
              prefixIcon: Icon(icono, color: Colors.pinkAccent),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
        ],
      ),
    );
  }
}