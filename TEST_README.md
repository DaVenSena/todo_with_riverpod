# Guía de Testing - Todo Riverpod

Este proyecto incluye una suite completa de tests unitarios y de integración.

## Configuración Inicial

### 1. Instalar dependencias

```bash
flutter pub get
```

### 2. Generar mocks para los tests

Los tests unitarios utilizan mocks generados por Mockito. Para generarlos, ejecuta:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Este comando generará los archivos `.mocks.dart` necesarios para los tests.

## Estructura de Tests

### Tests Unitarios

Los tests unitarios están organizados en las siguientes categorías:

#### 1. Tests de Modelos (`test/domain/models/`)
- `task_model_test.dart` - Tests para el modelo de tareas
- `user_model_test.dart` - Tests para el modelo de usuarios

#### 2. Tests de Entities (`test/data/entities/`)
- `task_entity_test.dart` - Tests para la entidad de tareas
- `user_entity_test.dart` - Tests para la entidad de usuarios

#### 3. Tests de Use Cases (`test/domain/usecases/`)
- **Autenticación** (`auth/`)
  - `sign_in_usecase_test.dart` - Test de inicio de sesión
  - `sign_up_usecase_test.dart` - Test de registro
- **Tareas** (`tasks/`)
  - `add_task_usecase_test.dart` - Test de agregar tarea
  - `get_tasks_usecase_test.dart` - Test de obtener tareas
  - `update_task_usecase_test.dart` - Test de actualizar tarea
  - `delete_task_usecase_test.dart` - Test de eliminar tarea

#### 4. Tests de Repositorios (`test/data/repository/`)
- `tasks_repo_impl_test.dart` - Tests del repositorio de tareas
- `users_repo_impl_test.dart` - Tests del repositorio de usuarios

#### 5. Tests de Providers (`test/presentation/providers/`)
- `task_provider_test.dart` - Tests del provider de tarea seleccionada
- `user_provider_test.dart` - Tests del provider de autenticación

#### 6. Tests de Widgets (`test/presentation/views/`)
- `home_screen_test.dart` - Tests de la pantalla principal

### Tests de Integración

Los tests de integración verifican flujos completos de la aplicación:

#### `integration_test/app_test.dart`
- Flujo completo de registro, login y gestión de tareas
- Validación de campos vacíos en login
- Validación de contraseña corta en registro
- Crear y eliminar una tarea
- Validación de campos al crear tarea

## Ejecutar Tests

### Tests Unitarios

Para ejecutar todos los tests unitarios:

```bash
flutter test
```

Para ejecutar un test específico:

```bash
flutter test test/domain/models/task_model_test.dart
```

Para ejecutar tests con cobertura:

```bash
flutter test --coverage
```

Para ver el reporte de cobertura (requiere `genhtml` instalado):

```bash
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Tests de Integración

Para ejecutar los tests de integración en un dispositivo/emulador:

```bash
flutter test integration_test/app_test.dart
```

Para ejecutar en un dispositivo específico:

```bash
flutter devices  # Ver dispositivos disponibles
flutter test integration_test/app_test.dart -d <device_id>
```

## Cobertura de Tests

Los tests cubren las siguientes áreas:

- ✅ **Modelos**: Conversión entre entities y models
- ✅ **Entities**: Serialización y deserialización JSON
- ✅ **Use Cases**: Lógica de negocio de autenticación y gestión de tareas
- ✅ **Repositorios**: Implementación de repositorios con mocks de data sources
- ✅ **Providers**: Estados y notificadores de Riverpod
- ✅ **Widgets**: Interfaz de usuario y navegación
- ✅ **Integración**: Flujos completos de usuario

## Mejores Prácticas

1. **Antes de hacer commit**: Ejecuta `flutter test` para asegurar que todos los tests pasen
2. **Agregar nuevas funcionalidades**: Escribe tests primero (TDD)
3. **Mantener alta cobertura**: Apunta a mantener al menos 80% de cobertura
4. **Tests independientes**: Cada test debe poder ejecutarse de manera independiente
5. **Nombres descriptivos**: Los nombres de los tests deben describir claramente qué se está probando

## Comandos Útiles

```bash
# Instalar dependencias
flutter pub get

# Generar mocks
flutter pub run build_runner build --delete-conflicting-outputs

# Ejecutar todos los tests
flutter test

# Ejecutar tests con cobertura
flutter test --coverage

# Ejecutar tests de integración
flutter test integration_test/

# Limpiar y regenerar mocks
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs

# Ver tests mientras se ejecutan con más detalle
flutter test --reporter expanded
```

## Solución de Problemas

### Error: "Missing stub"
Si ves errores relacionados con mocks faltantes, regenera los mocks:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error: "Bad state: No test"
Asegúrate de que los tests estén dentro de bloques `test()` o `testWidgets()`.

### Tests de integración fallan
- Verifica que tengas un dispositivo/emulador ejecutándose
- Asegúrate de que la base de datos esté limpia antes de ejecutar los tests
- Los tests de integración pueden ser más lentos, ten paciencia

## Contribuir

Al agregar nuevas funcionalidades:
1. Escribe tests unitarios para la lógica de negocio
2. Escribe tests de widgets si agregas nuevas pantallas
3. Actualiza los tests de integración si afectan flujos completos
4. Ejecuta todos los tests antes de hacer commit
5. Mantén los tests simples y fáciles de entender

