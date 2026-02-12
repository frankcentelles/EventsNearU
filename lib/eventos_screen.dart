import 'package:flutter/material.dart';
import 'package:flutter_application_1/intereses_screen.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'background.dart';

class EventosScreen extends StatelessWidget {
  const EventosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Usamos el fondo reutilizable que ya creaste
      body: AppBackground(
        child: Stack(
          children: [

            // SafeArea evita que el contenido se meta debajo
            // de la barra de estado o notch del móvil
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ==============================
                  // Barra superior
                  // ==============================
                  Padding(
                    padding: const EdgeInsets.all(12),

                    // Contenedor que simula una "barra"
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),

                      // Decoración visual de la barra
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.45),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Row(
                        children: [

                          // Botón de volver atrás
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              // Llama a un método del MainScreen
                              // para volver a la pantalla anterior
                              mainScreenKey.currentState?.goBack();
                            },
                          ),

                          const SizedBox(width: 12),

                          // ==============================
                          // Buscador falso (abre overlay)
                          // ==============================
                          Expanded(
                            // GestureDetector detecta el toque
                            child: GestureDetector(
                              onTap: () => _showSearchOverlay(context),

                              // Caja visual del buscador
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 10),

                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.25),
                                  borderRadius:
                                      BorderRadius.circular(20),
                                ),

                                // Texto placeholder
                                child: Text(
                                  'Buscar...',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Icono calendario (decorativo de momento)
                          const Icon(
                            Icons.calendar_today,
                            color: Colors.white,
                          ),

                          const SizedBox(width: 12),

                          // Botón que abre pantalla de intereses
                          IconButton(
                            icon: const Icon(
                              Icons.tune,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const InteresesScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ==============================
                  // Título de la pantalla
                  // ==============================
                  const Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    child: Text(
                      'EVENTOS CERCANOS SEGUN\nPREFERENCIAS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // ==============================
                  // Lista de eventos
                  // ==============================
                  const Expanded(
                    // Expanded hace que la lista ocupe
                    // todo el espacio restante
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16),
                      child: ListaEventos(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // Overlay de búsqueda (pantalla flotante al pulsar buscar)
  // ==========================================================
  void _showSearchOverlay(BuildContext context) {
    showGeneralDialog(
      context: context,

      // Permite cerrar tocando fuera
      barrierDismissible: true,

      barrierLabel: '',

      // Oscurece el fondo
      barrierColor: Colors.black.withOpacity(0.45),

      pageBuilder: (_, __, ___) {
        return SafeArea(
          child: GestureDetector(

            // Si tocas fuera → se cierra
            onTap: () {
              Navigator.of(context).pop();
            },

            child: Material(
              color: Colors.transparent,

              child: Column(
                children: [

                  // GestureDetector interno
                  // evita que se cierre al tocar el buscador
                  GestureDetector(
                    onTap: () {},

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      color: Colors.white,

                      // Campo de texto real
                      child: const TextField(
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: 'Buscar evento...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

//
// ==========================================================
// LISTA DE EVENTOS
// ==========================================================
//

class ListaEventos extends StatelessWidget {
  const ListaEventos({super.key});

  @override
  Widget build(BuildContext context) {

    // ListView permite scroll vertical
    return ListView(
      children: const [

        // Cada uno es una tarjeta de evento
        EventoCard(),
        SizedBox(height: 16),

        EventoCard(),
        SizedBox(height: 16),

        EventoCard(),
      ],
    );
  }
}

//
// ==========================================================
// CARD DE EVENTO INDIVIDUAL
// ==========================================================
//

class EventoCard extends StatefulWidget {
  const EventoCard({super.key});

  @override
  State<EventoCard> createState() => _EventoCardState();
}

class _EventoCardState extends State<EventoCard> {

  // Variable que guarda si está en favoritos
  bool favorito = false;

  @override
  Widget build(BuildContext context) {
    return Container(

      // Estilo general de la tarjeta
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Imagen del evento
          ClipRRect(

            // Redondea solo la parte superior
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),

            child: Container(
              height: 160,
              color: Colors.grey.shade400,

              // Icono placeholder
              child: const Center(
                child: Icon(
                  Icons.image,
                  size: 50,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // Información del evento
          Padding(
            padding: const EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Fila título + favorito
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [

                    const Text(
                      'Nombre del evento',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    // Botón corazón
                    IconButton(
                      icon: Icon(
                        favorito
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: favorito
                            ? Colors.red
                            : Colors.black,
                      ),
                      onPressed: () {

                        // Cambia el estado visual
                        setState(() {
                          favorito = !favorito;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                const Text('Categoría'),
                const Text('Lugar (calle, municipio)'),

                const SizedBox(height: 4),

                const Text(
                  'Fecha y hora',
                  style:
                      TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

