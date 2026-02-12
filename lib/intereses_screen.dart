import 'package:flutter/material.dart';
import 'background.dart';

class InteresesScreen extends StatefulWidget {
  const InteresesScreen({super.key});

  @override
  State<InteresesScreen> createState() => _InteresesScreenState();
}

class _InteresesScreenState extends State<InteresesScreen> {

  // Mapa que guarda cada interés y si está seleccionado o no
  final Map<String, bool> intereses = {
    'Deportes': false,
    'Literatura': false,
    'Música': false,
    'Baile': false,
    'Arte': false,
    'Tecnología': false,
    'Cocina': false,
    'Emprendimiento': false,
    'Viajes': false,
    'Ocio nocturno': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground( // FONDO reutilizable con imagen
        child: Stack(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [

                    // Título pantalla
                    const Text(
                      'INTERESES',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Lista scrolleable de intereses
                    Expanded(
                      child: ListView(

                        // Recorre el mapa y crea un item por interés
                        children: intereses.keys.map((interes) {

                          // Estado actual del interés
                          final selected = intereses[interes]!;

                          return GestureDetector(

                            // Al pulsar cambia selección
                            onTap: () {

                              setState(() {
                                intereses[interes] = !selected;
                              });

                              // Mensaje inferior de confirmación
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    selected
                                        ? '$interes deseleccionado'
                                        : '$interes seleccionado',
                                  ),
                                  duration: const Duration(milliseconds: 800),
                                ),
                              );
                            },

                            // Contenedor visual del interés
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),

                              decoration: BoxDecoration(

                                // Cambia color si está seleccionado
                                color: selected
                                    ? Colors.red.withOpacity(0.8)
                                    : Colors.white.withOpacity(0.9),

                                borderRadius: BorderRadius.circular(12),
                              ),

                              // Texto del interés
                              child: Text(
                                interes,
                                style: TextStyle(
                                  color: selected ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    // Botón aplicar cambios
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

                        onPressed: () {

                          // Vuelve a la pantalla anterior
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Aplicar',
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
}

