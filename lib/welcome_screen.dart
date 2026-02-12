import 'package:flutter/material.dart';
import 'inicio_sesion.dart';
import 'background.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Container(
          child: SafeArea(
            // SAFEAREA EVITA QUE EL CONTENIDO SE SOLAPE
            // CON LA BARRA DE NOTIFICACIONES O BORDES DEL MÓVIL
            child: Column(
              children: [
                const Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 1, vertical: 16),

                  // TEXTO DE BIENVENIDA SUPERIOR
                  child: Text(
                    'BIENVENIDO A...',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 100),

                // LOGO DE LA APP CON ICONO + NOMBRE
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.location_on,
                        color: Colors.red, size: 38),
                    SizedBox(width: 8),
                    Text(
                      'Events NearU',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // DESCRIPCIÓN DE LA APLICACIÓN
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'Descubre, crea y comparte eventos de forma sencilla y personalizada.\n\n'
                    'Explora actividades cercanas, encuentra planes que se adapten a tus intereses '
                    'y conecta con personas que comparten tus mismos gustos.\n\n\n'
                    'Empieza ahora a vivir nuevas experiencias.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ),


                const Spacer(),

                // BOTÓN INICIAR SESIÓN
                // NAVEGA A LA PANTALLA DE LOGIN
                _mainButton(
                  text: 'Iniciar sesión',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                // BOTÓN REGISTRARSE
                // ACTUALMENTE TAMBIÉN LLEVA A LOGIN (PROTOTIPO)
                _mainButton(
                  text: 'Registrarse',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 150),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // MÉTODO PARA CREAR BOTONES REUTILIZABLES
  // EVITA REPETIR CÓDIGO EN VARIAS PANTALLAS
  static Widget _mainButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: SizedBox(
        width: double.infinity,

        // BOTÓN ELEVATED PERSONALIZADO
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding:
                const EdgeInsets.symmetric(vertical: 16),

            // BORDES REDONDEADOS
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),

          onPressed: onPressed,

          // TEXTO DEL BOTÓN
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
