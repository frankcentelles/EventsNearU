import 'package:flutter/material.dart';
import 'package:flutter_application_1/intereses_screen.dart';
import 'crear_eventos.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'background.dart';

// ===============================
// PANTALLA DE PERFIL
// ===============================

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Scaffold = estructura base de cualquier pantalla (fondo, body, etc.)
      body: AppBackground( // Widget reutilizable que pone la imagen de fondo + capa oscura
        child: Stack( // Stack permite superponer elementos uno encima de otro
          children: [
            
            // SafeArea evita que el contenido se meta debajo del notch,
            // barra de notificaciones o botones del sistema
            SafeArea(
              child: Column( // Column = coloca elementos en vertical
                children: [

                  // ===============================
                  // BARRA SUPERIOR
                  // ===============================
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16, 
                      vertical: 8,
                    ),
                    child: Row( // Row = elementos en horizontal
                      children: [

                        // BOTÓN VOLVER
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                          onPressed: () {

                            // Cambia al TAB inicio usando la key global
                            mainScreenKey.currentState?.goToTab(0);

                            // (Esto no es navegación normal con Navigator,
                            // sirve para cambiar de pestaña en el menú inferior)
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12), 
                  // Espacio vertical entre elementos

                  // ===============================
                  // AVATAR USUARIO
                  // ===============================
                  const CircleAvatar(
                    radius: 50, // Tamaño del círculo
                    backgroundColor: Colors.white,

                    // Icono provisional
                    child: Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.grey,
                    ),

                    // (Esto no se utiliza con foto real todavía,
                    // pero sirve para mostrar imagen de perfil futura)
                  ),

                  const SizedBox(height: 12),

                  // ===============================
                  // NOMBRE USUARIO
                  // ===============================
                  const Text(
                    'Nombre Usuario',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),

                    // (Texto fijo de momento,
                    // no está conectado a base de datos / login)
                  ),

                  const SizedBox(height: 4),

                  // ===============================
                  // EMAIL / USERNAME
                  // ===============================
                  Text(
                    'usuario/email',
                    style: TextStyle(
                      color: Colors.white,
                    ),

                    // (Tampoco es dinámico aún,
                    // sirve como placeholder visual)
                  ),

                  const SizedBox(height: 24),

                  // ===============================
                  // PANEL INFERIOR OPCIONES
                  // ===============================
                  Expanded(
                    // Expanded hace que este contenedor
                    // ocupe todo el espacio restante
                    child: Container(
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(

                        // Fondo blanco semitransparente
                        color: Colors.white.withOpacity(0.50),

                        // Bordes redondeados solo arriba
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(30),
                        ),
                      ),

                      // Lista que se puede hacer scroll
                      child: ListView(
                        children: [

                          // ===============================
                          // OPCIONES PERFIL
                          // ===============================

                          // Activar ubicación
                          PerfilItem(
                            icon: Icons.location_on,
                            text: 'Activar ubicación',
                            onTap: () {
                              // LÓGICA futura

                              // (No se utiliza aún,
                              // serviría para pedir permisos GPS)
                            },
                          ),

                          // Crear evento
                          PerfilItem(
                            icon: Icons.add_circle,
                            text: 'Crear evento',
                            onTap: () {

                              // Navega a la pantalla CrearEvento
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CrearEventoScreen(),
                                ),
                              );
                            },
                          ),

                          // Calendario
                          PerfilItem(
                            icon: Icons.calendar_month,
                            text: 'Calendario',
                            onTap: () {
                              // LÓGICA futura

                              // (Servirá para mostrar eventos en calendario)
                            },
                          ),

                          // Intereses
                          PerfilItem(
                            icon: Icons.favorite,
                            text: 'Intereses',
                            onTap: () {

                              // Abre pantalla de intereses
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const InteresesScreen(),
                                ),
                              );
                            },
                          ),

                          // Mis eventos
                          PerfilItem(
                            icon: Icons.event,
                            text: 'Mis eventos',
                            onTap: () {
                              // LÓGICA futura

                              // (Aquí irían eventos creados o guardados)
                            },
                          ),

                          // Ajustes
                          PerfilItem(
                            icon: Icons.settings,
                            text: 'Ajustes',
                            onTap: () {
                              // LÓGICA futura

                              // (Configuración de la app)
                            },
                          ),

                          // Cerrar sesión
                          PerfilItem(
                            icon: Icons.logout,
                            text: 'Cerrar sesión',

                            // Activa estilo rojo
                            isLogout: true,

                            onTap: () {
                              // LÓGICA futura

                              // (Logout Firebase / borrar sesión / volver a login)
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // (El Stack aquí no es estrictamente necesario
        // porque no superpones widgets extra,
        // pero sirve si en futuro añades botones flotantes, banners, etc.)
      ),
    );
  }
}

// WIDGET REUTILIZABLE → ITEM DE CADA OPCIÓN DEL PERFIL

class PerfilItem extends StatelessWidget {

  final IconData icon;        // Icono de la izquierda
  final String text;          // Texto de la opción
  final bool isLogout;        // Si es logout cambia a rojo
  final VoidCallback? onTap;  // Acción al pulsar

  const PerfilItem({
    super.key,
    required this.icon,
    required this.text,
    this.isLogout = false,
    this.onTap, 
  });

  @override
  Widget build(BuildContext context) {
    return Card( // Tarjeta visual de cada opción

      color: Colors.white.withOpacity(0.9), // Fondo semitransparente
      elevation: 2, // Sombra
      margin: const EdgeInsets.symmetric(vertical: 8),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: ListTile( // Diseño típico de lista de opciones

        // Icono izquierda
        leading: Icon(
          icon,
          color: isLogout ? Colors.red : Colors.black,
        ),

        // Texto
        title: Text(
          text,
          style: TextStyle(
            color: isLogout ? Colors.red : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),

        // Flecha derecha visual
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),

        // Acción al pulsar
        onTap: onTap,
      ),
    );
  }
}
