import 'package:flutter/material.dart';
import 'main_screen.dart';
import 'eventos_screen.dart';
import 'mapa_screen.dart';
import 'inicio_sesion.dart';
import 'welcome_screen.dart';

// Función principal de la aplicación.
// Es el punto de entrada de cualquier app en Flutter (equivalente al main de Java).
void main() {
  // runApp inicia la ejecución de la aplicación
  // y recibe como parámetro el widget raíz (MyApp).
  runApp(const MyApp());
}

// Clase principal de la aplicación.
// Extiende de StatelessWidget porque esta parte no cambia su estado.
class MyApp extends StatelessWidget {
  // Constructor constante de la clase.
  // El "super.key" permite identificar el widget dentro del árbol de widgets.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // El método build construye la interfaz gráfica.
    // Devuelve el widget principal de la app.
    return MaterialApp(
      // Oculta la etiqueta roja de "DEBUG" que aparece por defecto arriba a la derecha.
      debugShowCheckedModeBanner: false,

      // MaterialApp es el contenedor general de la aplicación:
      // gestiona navegación, temas, rutas, etc.

      // "home" define cuál es la primera pantalla que se muestra
      // cuando se abre la aplicación.
      home: WelcomeScreen(), // primero la pantalla de bienvenida
    );
  }
}
