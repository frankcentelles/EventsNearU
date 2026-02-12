import 'package:flutter/material.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'eventos_screen.dart';
import 'background.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // FONDO GENERAL DE LA APP (IMAGEN + CAPA OSCURA)
      body: AppBackground(
        child: Stack(
          children: [

            // LOGO SUPERIOR FIJO
            // SAFEAREA EVITA QUE SE META EN EL NOTCH O BARRA DE ESTADO
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [

                    // ICONO DE UBICACIÓN (PARTE DEL LOGO)
                    Icon(Icons.location_on, color: Colors.red, size: 36),
                    SizedBox(width: 8),

                    // NOMBRE DE LA APP
                    Text(
                      'Events NearU',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // FORMULARIO PRINCIPAL
            // CENTER LO CENTRA EN PANTALLA
            Center(
              child: SingleChildScrollView(

                // PERMITE HACER SCROLL SI EL MÓVIL ES PEQUEÑO
                padding: const EdgeInsets.symmetric(horizontal: 24),

                child: Container(
                  margin: const EdgeInsets.only(top: 120),
                  padding: const EdgeInsets.all(24),

                  // CAJA OSCURA TRANSPARENTE PARA LEER MEJOR LOS CAMPOS
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      // TEXTO SUPERIOR DEL FORMULARIO
                      const Text(
                        'Bienvenido de nuevo',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 24),

                      // CAMPO CORREO ELECTRÓNICO
                      _label('Correo electrónico'),
                      _inputField(
                        hint: 'Introduce tu correo',
                        icon: Icons.email,
                      ),

                      const SizedBox(height: 16),

                      // CAMPO USUARIO
                      _label('Usuario'),
                      _inputField(
                        hint: 'Introduce tu usuario',
                        icon: Icons.person,
                      ),

                      const SizedBox(height: 16),

                      // CAMPO FECHA CON CALENDARIO
                      _label('Fecha de nacimiento'),
                      _dateField(context),

                      const SizedBox(height: 16),

                      // CAMPO CONTRASEÑA
                      // OBSCURE TRUE OCULTA EL TEXTO
                      _label('Contraseña'),
                      _inputField(
                        hint: 'Introduce tu contraseña',
                        icon: Icons.lock,
                        obscure: true,
                      ),

                      const SizedBox(height: 24),

                      // BOTÓN INICIAR SESIÓN
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),

                        // NAVEGA AL MAINSCREEN
                        // PUSHREPLACEMENT EVITA VOLVER ATRÁS AL LOGIN
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MainScreen(key: mainScreenKey),
                            ),
                          );
                        },

                        child: const Text(
                          'Iniciar sesión',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // RECUPERAR CONTRASEÑA (SIN LÓGICA IMPLEMENTADA)
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          '¿Ha olvidado la contraseña?',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // BOTÓN REGISTRO
                      // EN PROTOTIPO LLEVA AL MISMO SITIO
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MainScreen(key: mainScreenKey),
                            ),
                          );
                        },
                        child: const Text(
                          'Registrarse',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET LABEL
  // TEXTO QUE VA ENCIMA DE CADA CAMPO
  static Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // CAMPO DE TEXTO REUTILIZABLE
  // SIRVE PARA CORREO, USUARIO Y CONTRASEÑA
  static Widget _inputField({
    required String hint,
    required IconData icon,
    bool obscure = false,
  }) {
    return TextField(

      // SI ES TRUE OCULTA EL TEXTO (PASSWORD)
      obscureText: obscure,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),

        // BORDE REDONDEADO
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // CAMPO SELECTOR DE FECHA
  static Widget _dateField(BuildContext context) {
    return TextField(

      // IMPIDE ESCRIBIR A MANO
      readOnly: true,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        prefixIcon:
            const Icon(Icons.calendar_today, color: Colors.white70),
        hintText: 'Selecciona una fecha',
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),

      // AL TOCAR SE ABRE EL CALENDARIO
      onTap: () async {
        await showDatePicker(
          context: context,
          initialDate: DateTime(2000),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );
      },
    );
  }
}
