import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  Widget _buildMenuButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: Icon(icon, size: 26),
          label: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          onPressed: () {
            Navigator.pushNamed(context, route);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.color2,
              child: Icon(Icons.menu_book, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              'Bienvenido',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.color1,
              ),
            ),
            const SizedBox(height: 20),
            _buildMenuButton(
              context,
              icon: Icons.person,
              label: 'Perfil',
              route: '/perfil',
              color: AppColors.color1,
            ),
            _buildMenuButton(
              context,
              icon: Icons.person_add,
              label: 'Registrar Alumno',
              route: '/registrar',
              color: AppColors.color2,
            ),
            _buildMenuButton(
              context,
              icon: Icons.list_alt,
              label: 'Listar Alumnos',
              route: '/listar',
              color: AppColors.color3,
            ),
            _buildMenuButton(
              context,
              icon: Icons.help_outline,
              label: 'Preguntas Frecuentes',
              route: '/preguntas',
              color: AppColors.color4,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.color1, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.logout, color: AppColors.color1),
                label: const Text(
                  'Cerrar Sesión',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.color1,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}