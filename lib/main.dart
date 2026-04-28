import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Imagen de fondo que ocupa toda la pantalla
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/fondo.jpg'), // Nombre de tu archivo de fondo
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Filtro oscuro (con el código actualizado de values)
          Container(color: Colors.black.withValues(alpha: 0.8)),

          // --- AQUÍ ESTÁN LOS CAMBIOS ---

          // 2. Logo posicionado en la parte superior
          Positioned(
            top: 60, // Distancia desde el borde superior de la pantalla
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/logo.png', // Nombre de tu archivo de logo
                width: 180, // Lo hacemos un poco más grande
              ),
            ),
          ),

          // 3. Textos centrados (Ya sin el Icono)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                // Agregamos un SizedBox para dar espacio arriba y que los textos
                // queden centrados visualmente en la zona oscura.
                SizedBox(height: 100),

                Text(
                  'Hello World',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Bienvenido a MyHomeApp',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}