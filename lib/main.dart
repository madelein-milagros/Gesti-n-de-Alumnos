import 'package:flutter/material.dart';
import 'colors/app_colors.dart';
import 'screens/login_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/perfil_screen.dart';
import 'screens/registrar_alumno_screen.dart';
import 'screens/listar_alumnos_screen.dart';
import 'screens/preguntas_frecuentes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Application 1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.color1,
        scaffoldBackgroundColor: AppColors.color5,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.color1,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/menu': (context) => const MenuScreen(),
        '/perfil': (context) => const PerfilScreen(),
        '/registrar': (context) => const RegistrarAlumnoScreen(),
        '/listar': (context) => const ListarAlumnosScreen(),
        '/preguntas': (context) => const PreguntasFrecuentesScreen(),
      },
    );
  }
}