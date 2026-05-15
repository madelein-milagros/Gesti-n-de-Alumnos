import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class RegistrarAlumnoScreen extends StatelessWidget {
  const RegistrarAlumnoScreen({super.key});

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: AppColors.color2),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.color2, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Alumno')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.color2,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: const [
                  Icon(Icons.person_add, color: Colors.white, size: 40),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Complete los datos del alumno',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(decoration: _inputDecoration('Nombres', Icons.person)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('Apellidos', Icons.person_outline)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('DNI', Icons.badge)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('Edad', Icons.cake)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('Correo', Icons.email)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('Teléfono', Icons.phone)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('Carrera', Icons.school)),
            const SizedBox(height: 14),
            TextField(decoration: _inputDecoration('Ciclo', Icons.calendar_today)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.color1, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.cancel, color: AppColors.color1),
                      label: const Text(
                        'Cancelar',
                        style: TextStyle(color: AppColors.color1),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.color2,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.save),
                      label: const Text('Guardar'),
                      onPressed: () {},
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}