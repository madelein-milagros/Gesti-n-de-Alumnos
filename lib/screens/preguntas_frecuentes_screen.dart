import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class PreguntasFrecuentesScreen extends StatelessWidget {
  const PreguntasFrecuentesScreen({super.key});

  final List<Map<String, String>> preguntas = const [
    {
      'pregunta': '¿Cómo registro un nuevo alumno?',
      'respuesta': 'Ve al menú principal y selecciona "Registrar Alumno". Completa todos los campos y presiona "Guardar".'
    },
    {
      'pregunta': '¿Dónde puedo ver la lista de alumnos?',
      'respuesta': 'En el menú principal, presiona el botón "Listar Alumnos" para ver todos los alumnos registrados.'
    },
    {
      'pregunta': '¿Cómo edito mi perfil?',
      'respuesta': 'Accede a la opción "Perfil" desde el menú principal para ver tu información personal.'
    },
    {
      'pregunta': '¿Cómo cierro sesión?',
      'respuesta': 'En el menú principal, presiona el botón "Cerrar Sesión" al final de la pantalla.'
    },
    {
      'pregunta': '¿Puedo recuperar mi contraseña?',
      'respuesta': 'Por el momento contacta al administrador del sistema para recuperar tu contraseña.'
    },
    {
      'pregunta': '¿Los datos se guardan automáticamente?',
      'respuesta': 'Sí, todos los datos ingresados se guardan automáticamente al presionar el botón correspondiente.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preguntas Frecuentes')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.color1, AppColors.color3],
              ),
            ),
            child: Column(
              children: const [
                Icon(Icons.help_outline, color: Colors.white, size: 50),
                SizedBox(height: 8),
                Text(
                  '¿Tienes dudas?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Aquí encontrarás las respuestas',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: preguntas.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.color4,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      preguntas[index]['pregunta']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.color1,
                      ),
                    ),
                    iconColor: AppColors.color2,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          preguntas[index]['respuesta']!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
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