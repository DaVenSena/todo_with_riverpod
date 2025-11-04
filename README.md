# Todo App con Riverpod

Aplicación de gestión de tareas desarrollada en Flutter con arquitectura limpia y Riverpod para la gestión de estado.

## 📋 Descripción

Esta es una aplicación de lista de tareas (To-Do) que permite a los usuarios gestionar sus tareas diarias de manera eficiente. La aplicación cuenta con autenticación de usuarios y persistencia local de datos mediante SQLite.

## ✨ Características

- ✅ **Gestión de Tareas**: Crear, leer, actualizar y eliminar tareas
- 👤 **Autenticación de Usuarios**: Sistema de registro e inicio de sesión
- 💾 **Persistencia Local**: Almacenamiento en SQLite para acceso offline
- ✔️ **Marcar Tareas Completadas**: Seguimiento del estado de cada tarea
- 🎨 **Material Design 3**: Interfaz moderna y adaptativa
- 📱 **Multi-plataforma**: Compatible con Android, iOS, Web, Windows, Linux y macOS

## 🏗️ Arquitectura

El proyecto sigue los principios de **Clean Architecture**, dividido en tres capas principales:

### 1. Domain (Dominio)
Contiene la lógica de negocio pura e independiente del framework:
- **Models**: Modelos de datos (`TaskModel`, `UserModel`)
- **Repositories**: Interfaces de repositorios abstractos
- **UseCases**: Casos de uso específicos para cada operación
  - Auth: `SignInUseCase`, `SignUpUseCase`, `SignOutUseCase`
  - Tasks: `AddTaskUseCase`, `GetTasksUseCase`, `UpdateTaskUseCase`, `DeleteTaskUseCase`, `SetDoneUseCase`

### 2. Data (Datos)
Implementa las interfaces definidas en el dominio:
- **Entities**: Entidades de base de datos
- **DataSources**: Fuentes de datos (local con SQLite)
- **Repositories**: Implementaciones concretas de los repositorios

### 3. Presentation (Presentación)
Capa de interfaz de usuario:
- **Views**: Pantallas de la aplicación
  - Auth: Wrapper de autenticación, pantallas de login/registro
  - Home: Pantalla principal con lista de tareas
  - Tasks: Agregar y editar tareas
- **Providers**: Proveedores de Riverpod para gestión de estado
- **Controllers**: Controladores de lógica de presentación

## 🛠️ Tecnologías

- **Flutter**: SDK ^3.9.2
- **Riverpod**: ^3.0.3 (Gestión de estado)
- **SQLite**: ^2.4.2 (Base de datos local)
- **SharedPreferences**: ^2.5.3 (Almacenamiento de preferencias)
- **Intl**: ^0.19.0 (Internacionalización y formatos)

## 📦 Requisitos Previos

Antes de ejecutar el proyecto, asegúrate de tener instalado:

- Flutter SDK 3.9.2 o superior
- Dart SDK 3.9.2 o superior
- Un editor de código (VS Code, Android Studio, IntelliJ IDEA, Cursor)
- Emulador o dispositivo físico para pruebas

### Verificar instalación de Flutter

```bash
flutter doctor
```

## 🚀 Instalación y Ejecución

### 1. Clonar el repositorio

```bash
git clone https://github.com/DaVenSena/todo_with_riverpod.git
cd todo_riverpod
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Ejecutar la aplicación

#### En modo debug:
```bash
flutter run
```

#### En un dispositivo específico:
```bash
# Listar dispositivos disponibles
flutter devices

# Ejecutar en un dispositivo específico
flutter run -d <device-id>
```

#### En diferentes plataformas:

**Android:**
```bash
flutter run -d android
```

**iOS (requiere macOS):**
```bash
flutter run -d ios
```

**Web:**
```bash
flutter run -d chrome
```

**Windows:**
```bash
flutter run -d windows
```

**macOS:**
```bash
flutter run -d macos
```

**Linux:**
```bash
flutter run -d linux
```

### 4. Compilar para producción

#### Android (APK):
```bash
flutter build apk --release
```

#### Android (App Bundle):
```bash
flutter build appbundle --release
```

#### iOS:
```bash
flutter build ios --release
```

#### Web:
```bash
flutter build web --release
```

#### Windows:
```bash
flutter build windows --release
```

#### macOS:
```bash
flutter build macos --release
```

#### Linux:
```bash
flutter build linux --release
```

## 📱 Uso de la Aplicación

1. **Registro/Login**: Al iniciar la aplicación, deberás crear una cuenta o iniciar sesión
2. **Ver Tareas**: La pantalla principal muestra todas tus tareas
3. **Agregar Tarea**: Presiona el botón flotante "+" para crear una nueva tarea
4. **Editar Tarea**: Toca una tarea para ver sus detalles y editarla
5. **Marcar como Completada**: Marca el checkbox para completar una tarea
6. **Eliminar Tarea**: Desliza o usa la opción de eliminar en los detalles

## 🧪 Ejecutar Tests

```bash
# Ejecutar todos los tests
flutter test

# Ejecutar tests con cobertura
flutter test --coverage
```

## 📁 Estructura del Proyecto

```
lib/
├── app/                    # Configuración de la aplicación
│   ├── app.dart           # Widget principal
│   ├── app_constants.dart # Constantes
│   ├── app_prefs.dart     # Preferencias
│   └── functions.dart     # Funciones auxiliares
├── data/                   # Capa de datos
│   ├── data_source/       # Fuentes de datos
│   ├── entities/          # Entidades de BD
│   └── repository/        # Implementaciones
├── domain/                 # Capa de dominio
│   ├── models/            # Modelos de negocio
│   ├── repositories/      # Interfaces
│   └── usecases/          # Casos de uso
├── presentation/           # Capa de presentación
│   ├── providers/         # Proveedores Riverpod
│   └── views/             # Pantallas
└── main.dart              # Punto de entrada
```

## 🔧 Configuración

La aplicación utiliza SQLite para almacenamiento local, por lo que no requiere configuración adicional de base de datos. Los datos se almacenan automáticamente en el dispositivo del usuario.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Haz un Fork del proyecto
2. Crea una rama para tu feature (`git checkout -b feature/NuevaCaracteristica`)
3. Commit tus cambios (`git commit -m 'Agrega nueva característica'`)
4. Push a la rama (`git push origin feature/NuevaCaracteristica`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👨‍💻 Autor

David Venegas

---

**Nota**: Este es un proyecto de aprendizaje que demuestra las mejores prácticas en desarrollo Flutter con arquitectura limpia y gestión de estado con Riverpod.
