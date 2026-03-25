import 'package:flutter/material.dart';
// IMPORTANTE: Asegúrate de que estas rutas coincidan con tus carpetas
import 'pantallas/inicio.dart'; 
import 'pantallas/login.dart';
import 'pantallas/registrarse.dart';

void main() {
  runApp(const DivineBeautyApp());
}

class DivineBeautyApp extends StatelessWidget {
  const DivineBeautyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DivineBeauty',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        // Aquí estaba el error, se escribe así:
        useMaterial3: true, 
      ),
      home: const InicioPantalla(),
    );
  }
}