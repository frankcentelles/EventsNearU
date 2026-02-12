import 'package:flutter/material.dart';
import 'package:flutter_application_1/intereses_screen.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'crear_eventos.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({super.key});

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {

  // Coordenadas iniciales donde se centrará el mapa
  // En este caso Madrid
  final LatLng _centroInicial =
      const LatLng(40.4168, -3.7038);

  // Controlador del mapa → permite moverlo,
  // hacer zoom, centrar ubicación, etc.
  late final MapController _mapController;

  @override
  void initState() {
    super.initState();

    // Inicializamos el controlador
    _mapController = MapController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ==================================================
          // MAPA (capa de fondo)
          // ==================================================
          FlutterMap(

            // Conectamos el controlador
            mapController: _mapController,

            options: MapOptions(

              // Punto inicial donde se abre el mapa
              initialCenter: _centroInicial,

              // Nivel de zoom inicial
              // (más alto = más cerca)
              initialZoom: 12,
            ),

            children: [

              // Capa de tiles → dibuja el mapa
              TileLayer(

                // URL de OpenStreetMap
                urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',

                // Subdominios para cargar más rápido
                subdomains: const ['a', 'b', 'c'],
              ),
            ],
          ),

          // ==================================================
          // CAPA SUPERIOR (barra + título)
          // ==================================================
          SafeArea(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                // ==============================
                // Barra superior
                // ==============================
                Padding(
                  padding: const EdgeInsets.all(12),

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),

                    decoration: BoxDecoration(
                      color:
                          Colors.black.withOpacity(0.45),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: Row(
                      children: [

                        // Botón volver
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                          onPressed: () {

                            // Cambia al tab 0 del MainScreen
                            mainScreenKey
                                .currentState
                                ?.goToTab(0);
                          },
                        ),

                        const SizedBox(width: 12),

                        // ==============================
                        // Buscador (abre overlay)
                        // ==============================
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                _showSearchOverlay(
                                    context),

                            child: Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.white
                                    .withOpacity(0.25),
                                borderRadius:
                                    BorderRadius
                                        .circular(20),
                              ),

                              child: Text(
                                'Buscar...',
                                style: TextStyle(
                                  color: Colors.white
                                      .withOpacity(0.8),
                                  fontStyle:
                                      FontStyle.italic,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Icono calendario decorativo
                        const Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                        ),

                        const SizedBox(width: 12),

                        // Botón filtros / intereses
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
                      horizontal: 16,
                      vertical: 16),
                  child: Text(
                    'MAPA DE EVENTOS CERCANOS',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // BOTONES FLOTANTES
          // ==================================================
          Positioned(

            // Posición en pantalla
            bottom: 110,
            right: 16,

            child: Column(
              children: [

                // ==============================
                // Botón crear evento
                // ==============================
                FloatingActionButton(
                  heroTag: 'add',

                  // Color del botón
                  backgroundColor: Colors.red,

                  onPressed: () {

                    // Navega a la pantalla
                    // de creación de eventos
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const CrearEventoScreen(),
                      ),
                    );
                  },

                  child: const Icon(Icons.add),
                ),

                const SizedBox(height: 12),

                // ==============================
                // Botón centrar ubicación
                // ==============================
                FloatingActionButton(
                  heroTag: 'location',
                  backgroundColor: Colors.red,

                  onPressed: () {

                    // Mueve el mapa al centro inicial
                    // y aplica zoom 12
                    _mapController.move(
                        _centroInicial, 12);
                  },

                  child: const Icon(
                      Icons.my_location),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // Overlay de búsqueda (igual que en eventos)
  // ==========================================================
  void _showSearchOverlay(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor:
          Colors.black.withOpacity(0.45),

      pageBuilder: (_, __, ___) {
        return SafeArea(
          child: GestureDetector(

            // Cierra al tocar fuera
            onTap: () {
              Navigator.of(context).pop();
            },

            child: Material(
              color: Colors.transparent,

              child: Column(
                children: [

                  // Evita cierre al tocar dentro
                  GestureDetector(
                    onTap: () {},

                    child: Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      color: Colors.white,

                      child: const TextField(
                        autofocus: true,
                        decoration:
                            InputDecoration(
                          hintText:
                              'Buscar evento...',
                          border:
                              InputBorder.none,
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

