import 'package:flutter/material.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'intereses_screen.dart';
import 'background.dart';

// Pantalla para crear un nuevo evento
// Es Stateful porque recoge datos que escribe el usuario
class CrearEventoScreen extends StatefulWidget {
  const CrearEventoScreen({super.key});

  @override
  State<CrearEventoScreen> createState() => _CrearEventoScreenState();
}

class _CrearEventoScreenState extends State<CrearEventoScreen> {

  // Controladores para recoger lo que escribe el usuario en los campos
  // Sirven para acceder al texto introducido
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController fechaController = TextEditingController();
  final TextEditingController ubicacionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground( // Fondo reutilizable con imagen + capa oscura
        child: Stack( // Stack permite superponer elementos si hiciera falta
          children: [
            SafeArea(
              // Evita que el contenido se meta bajo la barra del móvil
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Título de la pantalla
                    const Text(
                      'CREAR UN EVENTO',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ─────────────────────────────
                    // Campo nombre
                    // ─────────────────────────────
                    _label('Nombre del evento'),
                    _input(nombreController),

                    const SizedBox(height: 16),

                    // ─────────────────────────────
                    // Campo descripción
                    // Permite varias líneas
                    // ─────────────────────────────
                    _label('Descripción'),
                    _input(descripcionController, maxLines: 3),

                    const SizedBox(height: 16),

                    // ─────────────────────────────
                    // Selector de fecha
                    // Abre calendario emergente
                    // ─────────────────────────────
                    _label('Fecha de celebración'),
                    _dateField(context),

                    const SizedBox(height: 16),

                    // ─────────────────────────────
                    // Campo ubicación
                    // Preparado para seleccionar en mapa
                    // ─────────────────────────────
                    _label('Ubicación'),
                    _input(
                      ubicacionController,
                      hint: 'Seleccionar en el mapa',
                      icon: Icons.location_on,
                    ),

                    const SizedBox(height: 20),

                    // ─────────────────────────────
                    // Acceso a pantalla de intereses
                    // ─────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Intereses',
                          style: TextStyle(color: Colors.white),
                        ),

                        // Flecha para abrir selección de intereses
                        IconButton(
                          icon: const Icon(Icons.arrow_forward, color: Colors.white),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const InteresesScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    const Spacer(), // Empuja el botón hacia abajo

                    // ─────────────────────────────
                    // Botón crear evento
                    // ─────────────────────────────
                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),

                        // Al pulsar vuelve al MAIN mostrando eventos
                        // (No guarda datos aún, solo navega)
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MainScreen(key: mainScreenKey),
                            ),
                          );
                        },

                        child: const Text(
                          'Crear',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────
  // LABEL
  // Texto pequeño que actúa como etiqueta del campo
  // ─────────────────────────────
  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white),
    );
  }

  // ─────────────────────────────
  // INPUT reutilizable
  // Sirve para todos los campos de texto
  // ─────────────────────────────
  Widget _input(
    TextEditingController controller, {
    int maxLines = 1,
    String? hint,
    IconData? icon,
  }) {
    return TextField(

      // Conecta el campo con su controlador
      // Permite recoger el texto introducido
      controller: controller,

      // Permite varias líneas (solo en descripción)
      maxLines: maxLines,

      decoration: InputDecoration(
        fillColor: Colors.white.withOpacity(0.5),
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color.fromARGB(255, 8, 8, 8),
        ),

        // Icono opcional a la izquierda
        prefixIcon: icon != null ? Icon(icon) : null,

        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  // ─────────────────────────────
  // Campo de fecha con calendario emergente
  // ─────────────────────────────
  static Widget _dateField(BuildContext context) {
    return TextField(
      readOnly: true, // Evita escribir manualmente

      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.calendar_today,
          color: Color.fromARGB(255, 255, 255, 255),
        ),
        hintText: 'Selecciona una fecha',
        hintStyle: const TextStyle(
          color: Color.fromARGB(255, 8, 8, 8),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),

      // Abre el calendario al pulsar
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
