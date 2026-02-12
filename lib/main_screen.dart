import 'package:flutter/material.dart';
import 'inicio_sesion.dart';
import 'eventos_screen.dart';
import 'mapa_screen.dart';
import 'perfil_screen.dart';

// Declara una GlobalKey para poder acceder al estado de MainScreen
// desde otras pantallas (por ejemplo para volver atrás o cambiar de pestaña).
final GlobalKey<_MainScreenState> mainScreenKey =
    GlobalKey<_MainScreenState>();

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Índice de la pestaña actual
  int _currentIndex = 0;

  // Guarda la pestaña anterior (para volver atrás)
  int _previousIndex = 0;

  // Función para volver a la pantalla anterior
  void goBack() {
    setState(() {
      _currentIndex = _previousIndex;
    });
  }

  // Función para ir a una pestaña concreta
  void goToTab(int index) {
    setState(() {
      _currentIndex = _previousIndex;
      _currentIndex = index;
    });
  }

  // Lista de pantallas que se cargan en el menú inferior
  final List<Widget> _screens = const [
    EventosScreen(),
    MapaScreen(),
    PerfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack mantiene el estado de cada pantalla
      // aunque cambies entre pestañas
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      // Menú de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: const Color(0xFFD32F2F),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,

        // Cambia de pestaña al pulsar un icono
        onTap: (index) {
          setState(() {
            _previousIndex = _currentIndex;
            _currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
              icon: Icon(Icons.map), label: 'Mapa'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

