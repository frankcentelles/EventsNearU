import 'package:flutter/material.dart';

// Widget reutilizable para aplicar un fondo común a todas las pantallas
class AppBackground extends StatelessWidget {
  // "child" será el contenido propio de cada pantalla
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // IMAGEN DE FONDO
        // Positioned.fill hace que la imagen ocupe toda la pantalla
        Positioned.fill(
          child: Image.asset(
            'assets/images/fondo.jpg', // imagen guardada en assets
            fit: BoxFit.cover, // ajusta la imagen para cubrir todo el espacio
          ),
        ),

        // CAPA OSCURA
        // Se coloca encima de la imagen para oscurecerla
        // y mejorar la legibilidad del contenido
        Positioned.fill(
          child: Container(
            color: Colors.black.withOpacity(0.55), // opacidad del fondo
          ),
        ),

        // CONTENIDO
        // Aquí se muestra el contenido propio de cada pantalla
        // (formularios, textos, botones, etc.)
        child,
      ],
    );
  }
}
