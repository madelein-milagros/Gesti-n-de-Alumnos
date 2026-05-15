# 📚 Flutter Application 1 - Gestión de Alumnos

Aplicación móvil desarrollada en **Flutter** que permite gestionar alumnos a través de un sistema con autenticación, navegación entre pantallas, listados y formularios. Es un proyecto académico enfocado en el aprendizaje de **navegación con rutas nombradas** y **manejo de listas en Flutter**.

---

## 🎨 Paleta de colores

| Color | Hex | Uso |
|-------|-----|-----|
| 🟣 Color 1 | `#611F41` | Color principal (oscuro) |
| 🌸 Color 2 | `#8C2E57` | Botones y AppBar secundario |
| 💗 Color 3 | `#CB4578` | Acentos y degradados |
| 💖 Color 4 | `#FF71A3` | Botones secundarios |
| 🤍 Color 5 | `#FFA2D3` | Fondos suaves |

---

## ✨ Funcionalidades

- 🔐 **Login** con campos de usuario y contraseña.
- 🏠 **Menú principal** con 5 opciones de navegación.
- 👤 **Perfil** con información personal detallada.
- ➕ **Registrar Alumno** con formulario completo (solo diseño).
- 📋 **Listado de Alumnos** usando `ListView.builder`.
- ❓ **Preguntas Frecuentes** con tarjetas desplegables (`ExpansionTile`).
- 🚪 **Cerrar sesión** que regresa al login eliminando el historial.

---

## 🛠️ Tecnologías utilizadas

- **Flutter SDK** 3.x o superior
- **Dart** 3.x
- **Material Design 3**

---

## 📂 Estructura del proyecto

```
flutter_application_1/
└── lib/
    ├── main.dart                          # Punto de entrada y rutas
    ├── colors/
    │   └── app_colors.dart                # Paleta centralizada
    └── screens/
        ├── login_screen.dart              # Pantalla de inicio de sesión
        ├── menu_screen.dart               # Menú principal
        ├── perfil_screen.dart             # Perfil del usuario
        ├── registrar_alumno_screen.dart   # Formulario de registro
        ├── listar_alumnos_screen.dart     # Lista de alumnos (ListView)
        └── preguntas_frecuentes_screen.dart # FAQs (ExpansionTile)
```

## 🚀 Instalación y ejecución

### 1. Requisitos previos

Asegúrate de tener instalado:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión 3.0 o superior)
- [Android Studio](https://developer.android.com/studio) o [Visual Studio Code](https://code.visualstudio.com/)
- Un emulador Android o un dispositivo físico conectado
- [Git](https://git-scm.com/)

Verifica tu instalación de Flutter ejecutando:

```bash
flutter doctor
```

### 2. Clonar el repositorio

```bash
git clone https://github.com/madelein-milagros/Gesti-n-de-Alumnos
cd flutter_application_1
```

### 3. Instalar dependencias

```bash
flutter pub get
```

### 4. Ejecutar la aplicación

Asegúrate de tener un emulador abierto o un dispositivo conectado y ejecuta:

```bash
flutter run
```

También puedes ejecutarlo desde tu IDE presionando el botón **Run** ▶️.

---

## 📱 Flujo de navegación

```mermaid
graph TD
    A[Login] -->|INGRESAR| B[Menú Principal]
    B --> C[Perfil]
    B --> D[Registrar Alumno]
    B --> E[Listar Alumnos]
    B --> F[Preguntas Frecuentes]
    B --> G[Cerrar Sesión]
    G --> A
```

## 🧠 Conceptos clave aplicados

- **Rutas nombradas (`routes`)**: navegación declarativa registrada en `MaterialApp`.
- **`Navigator.pushNamed`**: navegar manteniendo el historial.
- **`pushReplacementNamed`**: reemplazar la pantalla actual (login → menú).
- **`pushNamedAndRemoveUntil`**: limpiar todo el historial (cerrar sesión).
- **`ListView.builder`**: renderizado eficiente de listas largas.
- **`ExpansionTile`**: tarjetas desplegables para mostrar/ocultar contenido.
- **`StatelessWidget` vs `StatefulWidget`**: diferenciación entre pantallas estáticas y dinámicas.
- **Tema global (`ThemeData`)**: estilos consistentes en toda la aplicación.

---

## 🔑 Credenciales de prueba

Por ahora el login no valida credenciales (solo es diseño), así que puedes presionar **INGRESAR** directamente sin escribir nada para acceder al menú.

---

## 📝 Notas

- Las pantallas de **Registrar Alumno** y **Perfil** muestran datos estáticos (solo diseño).
- La lista de alumnos contiene datos de ejemplo precargados.
- No hay persistencia de datos (base de datos local) en esta versión.

---

## 👨‍💻 Autor

**Ramos** — Estudiante de Ingeniería de Software

---

## 📄 Licencia

Proyecto académico de uso libre con fines educativos.
