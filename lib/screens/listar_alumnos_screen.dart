import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class ListarAlumnosScreen extends StatelessWidget {
  const ListarAlumnosScreen({super.key});

  // Lista de alumnos de ejemplo
  final List<Map<String, String>> alumnos = const [
    {'nombre': 'Carlos Pérez', 'edad': '38', 'carrera': 'Ing. Software', 'ciclo': 'V'},
    {'nombre': 'María Gómez', 'edad': '38', 'carrera': 'Ing. Sistemas', 'ciclo': 'IV'},
    {'nombre': 'Luis Torres', 'edad': '38', 'carrera': 'Ing. Software', 'ciclo': 'VI'},
    {'nombre': 'Ana Ramírez', 'edad': '38', 'carrera': 'Ing. Industrial', 'ciclo': 'III'},
    {'nombre': 'Pedro Castro', 'edad': '38', 'carrera': 'Ing. Software', 'ciclo': 'V'},
    {'nombre': 'Lucía Mendoza', 'edad': '38', 'carrera': 'Ing. Sistemas', 'ciclo': 'VII'},
    {'nombre': 'Jorge Vargas', 'edad': '38', 'carrera': 'Ing. Software', 'ciclo': 'II'},
    {'nombre': 'Sofía Reyes', 'edad': '38', 'carrera': 'Ing. Industrial', 'ciclo': 'V'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listado de Alumnos')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: AppColors.color2,
            child: Text(
              'Total de alumnos: ${alumnos.length}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: alumnos.length,
              itemBuilder: (context, index) {
                final alumno = alumnos[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.color3,
                      radius: 28,
                      child: Text(
                        alumno['nombre']![0],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      alumno['nombre']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.color1,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.cake, size: 14, color: AppColors.color2),
                            const SizedBox(width: 4),
                            Text('Edad: ${alumno['edad']} años'),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.school, size: 14, color: AppColors.color2),
                            const SizedBox(width: 4),
                            Text('${alumno['carrera']}'),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today, size: 14, color: AppColors.color2),
                            const SizedBox(width: 4),
                            Text('Ciclo: ${alumno['ciclo']}'),
                          ],
                        ),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.color3,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}